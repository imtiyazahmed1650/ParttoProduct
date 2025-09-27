public class ScheduledPartProductSync implements Schedulable {
    public void execute(SchedulableContext sc) {
        PartProductSyncBatch batchJob = new PartProductSyncBatch();
        Database.executeBatch(batchJob, 200);


    //  Execute in anonnymous window.
    // ScheduledPartProductSync scheduler = new ScheduledPartProductSync();
    // String cron = '0 0 6 * * ?';
    // System.schedule('Daily Part-to-Product Sync', cron, scheduler);
    }
}