package com.aurionpro.model;

import java.sql.Timestamp;

public class Transaction {
    private int txnId;
    private int accountId;
    private String accountNumber;  // ✅ Added field
    private String userName;       // ✅ Added field (FirstName + LastName)
    private String txnType;        // CREDIT, DEBIT, TRANSFER
    private double amount;
    private String toAccount;      // only used for TRANSFER
    private Timestamp txnDate;

    // Getters and Setters
    public int getTxnId() {
        return txnId;
    }
    public void setTxnId(int txnId) {
        this.txnId = txnId;
    }

    public int getAccountId() {
        return accountId;
    }
    public void setAccountId(int accountId) {
        this.accountId = accountId;
    }

    public String getAccountNumber() {
        return accountNumber;
    }
    public void setAccountNumber(String accountNumber) {
        this.accountNumber = accountNumber;
    }

    public String getUserName() {
        return userName;
    }
    public void setUserName(String userName) {
        this.userName = userName;
    }

    public String getTxnType() {
        return txnType;
    }
    public void setTxnType(String txnType) {
        this.txnType = txnType;
    }

    public double getAmount() {
        return amount;
    }
    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getToAccount() {
        return toAccount;
    }
    public void setToAccount(String toAccount) {
        this.toAccount = toAccount;
    }

    public Timestamp getTxnDate() {
        return txnDate;
    }
    public void setTxnDate(Timestamp txnDate) {
        this.txnDate = txnDate;
    }
}
