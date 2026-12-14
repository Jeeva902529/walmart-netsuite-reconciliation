-- ============================================================================
-- Optional Generic Walmart Marketplace <-> NetSuite Fee & Category Mappings
-- Contains ONLY standard Walmart Marketplace accounting categories (no client data).
-- ============================================================================

USE `walmart_reconciliation`;

TRUNCATE TABLE `report_maker_mapping`;
INSERT INTO `report_maker_mapping` (`wa`, `ns`) VALUES
('Commission on Product', 'Walmart Commission'),
('Extra Savings', 'Walmart Extra Savings'),
('Fee/Reimbursement', 'WFS Fulfillment fee'),
('Fee/Reimbursement', 'Walmart Business initiated discrete partner credit'),
('Item Fees', 'Walmart Return Shipping Charge'),
('Other tax (Fees)', 'Walmart Other tax (Fees)'),
('Product Price', 'principal'),
('Product tax', 'Walmart Tax'),
('Product tax withheld', 'Walmart TaxDiscount'),
('Promo Code', 'Walmart Promotion fee'),
('SEM Marketing Fee', 'Walmart SEM Marketing Fee'),
('Total Walmart Funded Savings', 'Walmart Total Walmart Funded Savings'),
('WFS Inventory Fee/Reimbursement', 'WFS FoundInventory'),
('WFS Inventory Fee/Reimbursement', 'Walmart WFS InventoryRemovalOrder'),
('WFS Inventory Fee/Reimbursement', 'WFS LongTermStorageFee'),
('WFS Inventory Fee/Reimbursement', 'WFS LostInventory'),
('WFS Inventory Fee/Reimbursement', 'Walmart WFS Refund'),
('WFS Inventory Fee/Reimbursement', 'WFS StorageFee'),
(NULL, 'WFS RC_InventoryRTVFee'),
('Fee/Reimbursement', 'Walmart Misc Invoices'),
('Fee/Reimbursement', 'Walmart Product Advertising'),
('WFS Inventory Fee/Reimbursement', 'WFS DamageInWarehouse'),
('WFS Inbound Fee', 'WFS InboundTransportationFee'),
('ExcessRefundAdjustment', 'Walmart ExcessRefundAdjustment'),
('WFS Inventory Fee/Reimbursement', 'WFS InventoryTransferFee'),
('Review Accelerator Fee', 'Walmart Review Accelerator'),
('WFS Inbound Fee', 'WFS PrepServiceFee'),
('WFS Fee/Reimbursement', 'WFS Charge'),
('Debit Payable', 'Walmart Social Commerce Creators'),
('Fee/Reimbursement', 'WFS Return Processing Fee'),
('Fee/Reimbursement', 'Walmart Return Center Refund Reversal'),
('WFS Inventory Fee/Reimbursement', 'Walmart WFS InventoryDisposalOrder'),
(NULL, 'WFS MultiChannelFulfillmentFee'),
(' Net Payable', 'Walmart Funds paid out upon request'),
('Retroactive Discount', 'Walmart DiscountAdjustment'),
('Fee/Reimbursement', 'Walmart WFS Returned Item Disposal Fee'),
('Fee/Reimbursement', 'Walmart WFS Returned Item Removal Fee'),
('Multichannel Fee/Reimbursement', 'WFS MultiChannelRefund'),
('Fee/Reimbursement', 'Walmart Funds withheld to cover future refunds');

TRUNCATE TABLE `ns_sku`;
INSERT INTO `ns_sku` (`wsku`, `nssku`) VALUES
('Funds paid out upon request', 'Walmart Funds paid out upon request'),
('SEM Marketing', 'Walmart SEM Marketing Fee'),
('WFS FoundInventory', 'WFS FoundInventory'),
('WFS InventoryRemovalOrder', 'Walmart WFS InventoryRemovalOrder'),
('WFS LongTermStorageFee', 'WFS LongTermStorageFee'),
('WFS MultiChannelFulfillmentFee', 'WFS MultiChannelFulfillmentFee'),
('WFS RC_InventoryRTVFee', 'WFS RC_InventoryRTVFee'),
('WFS StorageFee', 'WFS StorageFee'),
('WFS Refund', 'Walmart WFS Refund'),
('Misc Invoices', 'Walmart Misc Invoices'),
('Review Accelerator Fee', 'Walmart Review Accelerator'),
('WFS InventoryDisposalOrder', 'Walmart WFS InventoryDisposalOrder'),
('Review Accelerator', 'Walmart Review Accelerator');

-- Example client product SKU mapping (populate with your own catalog SKUs if needed):
-- INSERT INTO `sku` (`MSKU`, `Item`) VALUES ('DEMO-WALMART-SKU-001', 'DEMO-NETSUITE-ITEM-001');
