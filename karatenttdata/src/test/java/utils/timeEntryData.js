function timeEntryData(){
    var ZonedDateTime = Java.type('java.time.ZonedDateTime');
    var ZoneOffset = Java.type('java.time.ZoneOffset');
    var DateTimeFormatter = Java.type('java.time.format.DateTimeFormatter');

    function randInt(min, max){
        return Math.floor(Math.random() * (max - min + 1)) + min;
    }

    function format(dateTime){
        return dateTime.withZoneSameInstant(ZoneOffset.UTC).format(DateTimeFormatter.ISO_OFFSET_DATE_TIME);
    }

    function build(overrides){
        overrides = overrides || {};
        var now = ZonedDateTime.now(ZoneOffset.UTC);
        var start = now.minusMinutes(10);
        var end = start.plusMinutes(randInt(15, 120));
        var payload = {
            start: format(start),
            end: format(end),
            billable: true,
            description: 'Automated time entry ' + randInt(1000, 9999),
            projectId: overrides.projectId || '',
            customAttributes: overrides.customAttributes || [
                {
                    name: 'race',
                    namespace: 'user_info',
                    value: 'Asian'
                }
            ],
            tagIds: overrides.tagIds || []
        };

        for (var k in overrides){
            if (overrides.hasOwnProperty(k)){
                payload[k] = overrides[k];
            }
        }
        return payload;
    }

    return { build: build };
}
