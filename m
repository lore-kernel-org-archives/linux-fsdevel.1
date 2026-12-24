Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090767;
	b=Brlt4GX10HBvJZ+8L6/GDIR4DO7Ku9W5uUFXi2nt9bsX19ryEo+hSb9btn6nclNo4y1s
	 TeNDp3c92gL5IX0NQf4tyGRpaFldvLdquKUNlFiHpWoNs6b1ZZ4K8yPZQUOaz3LjryPnQ
	 zSDsZXE1744yxO457TagkbXXCX8EbTZQsST0svAtGfJJQQt4DUtCVZwbANbNnzR1BjX96
	 pt3rWcYiMNM9YXRoDeJYHAq5ep0RhnxzpU0HV/r3bEWqLNUyoxVtXFzY2sWNvtyONN4K9
	 pURFxJhAwPgwG6mr8rGYaBMlxmZQkXoiZHyFQP2AbJCLqRmXwMldjGiTNDlMdB1bRcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QGbe4anyF73v2R+X0m7MDIqBm7n+BvwIw73OtqvnrHU=;
	b=b7EFNytrGPBcwXRZkkJOvX3KaRgBSUb/RhOtRjSIetBwKCq9uqvnaTLUu6Iil40tsKNB
	 0iepR33JzgpgE53FC/0qtnDtmCPRja4OlwurTplvHFpxbsUuH48xCKxv2t0USGPxx+klw
	 fibTVK0gIkeEsFi21gFIwU+wRaZKkqLwSFYWvPPPv2TkdhefOjv6ON1dWv5xgLkOyw66H
	 6izVE25J4TBsqHVVsZKlqnw7oMbtYXNc3eaPs31wuNNRWY4waDcqp/GyrLo389NPVVoOp
	 G6+flVOG9CVULzX8p8MD71zF80ry9rrjtJso3u9UM56UjOd0QdpXSUTRqJSJU4VXErw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xk+K7UeS;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1693606A333
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 05:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1693606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xk+K7UeS
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1c00498b978so1580756c88.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 21:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798090766; x=1798695566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGbe4anyF73v2R+X0m7MDIqBm7n+BvwIw73OtqvnrHU=;
        b=Xk+K7UeSOroqjoQlahsZqo224D1P61CBau8GSvDQg2VODxAXcCDh6yqgQWuGspOQeK
         Qcry8kAC0HLag1K3SJuNS66YYK09ieZtgm9PD5SnIovpJfJFYSszfMn2+k/yb3I77M/H
         rMLYiCkoQKaUEnpd2jfosdUu5KxSxBs8xFur5FNmj0FEvjB+HTSewkNF3sMg/bLsbqvh
         2ieNfPQSjVyi7LmxT5ghtzT6ETAMsG26657yxz0Mg3MNPy74x74F8a1P9nyLQ2wX6m9h
         loH2b9zfu4DkwEW62JCe4eiRLbK8iTn08P/WWJNydChavgx3fy0k2yM+3wRy7ADNfHx4
         1m3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090766; x=1798695566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGbe4anyF73v2R+X0m7MDIqBm7n+BvwIw73OtqvnrHU=;
        b=1z5gOcQkETF6LLtMoD+RfO0EgoNbjD+y19iV8LqtJUVzO4m1NvXriZ6+NI+/1m4R2w
         LOhF5i1JKJj0vohnGoSqKaragsuZj5TowLa6NdT/gtLn3smfAPENrpClyht8Bt8ipGn7
         lJDJkqt4MWDKqoFe2b3YV5v7Ar8FeJDbVEZVP4oF3rjRURbGikc6XXaWpCsE6gQhWkvl
         +a44esEnlNgFtjiG2TCBVPX2n0N3WPxzimh+jeqVXA8fJO/7N0DorEisq15YqS6OnXwW
         c2o8qmovfTFRpiAifMWpKUVAhXGVjqa3Ns0/i3Z4uGyMmTDaYJ9LaGZKs4acl3itsr78
         VU8g==
X-Forwarded-Encrypted: i=1; AL+hErFVB5OHcxOF4pe2MzTo5YsQv+VrZvN1JE69W1HeR2rgVlXvdvT9WZTyOfN1PCc1ZRZinxGbsdTjnriDIraF@vger.kernel.org
X-Gm-Message-State: AB4q+uEuTFh3Jq2Ps2mgno5BdUb6lucaUhhAdHoD49XcxWWEBbnGTMEO
	dPO+ouyxcoNOVM8bx1hznFoGCUtpDRHx1ehI0GlpOxT3IJpHV/m3I/zd
X-Gm-Gg: AZFdTZfxWdiHS8UtRro8JUhOmH5/+iydbsUEkugU0kO9OWO2fpfvuxUTP8ET+x86CjJ
	PF31CasLvGTcUertZeD5TUKdSF51ZWQFSqUPvIJqLOGkE3jQ0PkbbPu6i9yOeFpKspc2Zr8g05E
	VYJXE20733UXztUNrsAoVbOugv5yqkZeLfroTcj4k+08f26LrYnqOa8bOwoOExUqOaDQs6dGJYV
	n8NcoNvbLRSV8BWlO23phbXno86UVogcr9y1rgSdfdY9OnyRqFpSDfoejvNowStvi1+sNTkOdqh
	cN/TCWt8IX/JglDp3aNPwxB7RKzO9WZj+koyd3Rlfi6PiG1kBD4pdZjT3SlRRBYAgeJaTngsO+i
	1nkyJLuYyHQEIjrrzognoplqPZGKk8EA566d9tWc0lfA5WRz5NIrxc7shiNirp5x0utiGaHRZ7b
	srzkgkmWkUJsLmAyHZTmeGVsGcXeytkZHK/Pc31QVj2lw8fhRfVCUOMLO8a7x1r83RnnQV8Wk64
	RuEZpxTRdux4rXEO4c4og7ZHjBD1pV8zboAw1K4aZgl1bGL/w3A3td7bQ/pKamfdBqmQkCEXNaQ
	3bJ/ofENEEdSNpzjNYHJkphlYhj8ks5Kk5MJ8ha8lJgJmxlIa5vdB/YrjbJucKP5zhUi3qeRLJ+
	PcLc6opjt9ISfDQg=
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38b181e7731mr12270924eec.1.1798090765622;
        Wed, 23 Dec 2026 21:39:25 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm1978305eec.2.2026.12.23.21.39.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 21:39:25 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 13:39:20 +0800
Message-ID: <20261224053920.47937-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

receive_encrypted_read() and smb2_decrypt_offload() assume a large
(> CIFSMaxBufSize) encrypted SMB2_READ response belongs to an async
netfs read and pass mid->callback_data to handle_read_data() as a
struct cifs_io_subrequest.  For synchronous READs such as SMB2_read()
or the related READ in smb2_query_mf_symlink(), callback_data is the
waiting task_struct, so a malicious server can make handle_read_data()
write I/O vector fields into task_struct and corrupt scheduler state.

Only route the response to handle_read_data() when the mid has an async
receive callback.  To serialize smb2_decrypt_offload() on decrypt_wq
against cifs_demultiplex_thread() lookup paths
(receive_encrypted_standard(), receive_encrypted_read(), and
unencrypted find_mid()/handle_mid()) without dequeuing async READ mids
prematurely, track demux ownership with a standalone bool mid->claimed
under server->mid_queue_lock.  __smb2_find_mid() skips claimed mids,
smb2_find_mid() marks the matched mid claimed, and dequeue_mid(),
smb2_reject_sync_read(), and the negative-return cleanup in
cifs_demultiplex_thread() clear it.  This keeps async READ mids on
pending_mid_q for handle_read_data() (avoiding double-dequeue and
stranding on STATUS_PENDING or STATUS_NETWORK_SESSION_EXPIRED) while
preventing concurrent demux and decrypt_wq ownership of the same mid.

Extract shared smb2_is_sync_read_mid() and smb2_reject_sync_read()
helpers for receive_encrypted_read() and smb2_decrypt_offload().  On
sync READ rejection, log via cifs_server_dbg(), record the response
credits and receipt time, dequeue the mid if still queued and mark it
MID_RESPONSE_MALFORMED under mid_queue_lock, invoke the mid callback,
wake waiters on server->response_q, and release the mid.  Return 0 with
no pending mid from receive_encrypted_read() so chained-PDU framing and
deferred reconnects remain intact.  Keep non-READ commands such as echo
and write on handle_read_data(), which rejects them with -EOPNOTSUPP
without invoking callbacks on a NULL resp_buf.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/cifsglob.h |  1 +
 fs/smb/client/connect.c  | 10 +++++++--
 fs/smb/client/smb2ops.c  | 44 +++++++++++++++++++++++++++++++++++++++-
 3 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1..8e18f14 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1767,6 +1767,7 @@ struct mid_q_entry {
 	__le16 command;		/* smb command code */
 	unsigned int optype;	/* operation type */
 	spinlock_t mid_lock;
+	bool claimed;		/* claimed by demux under mid_queue_lock */
 	bool wait_cancelled:1;  /* Cancelled while waiting for response */
 	bool deleted_from_q:1;  /* Whether Mid has been dequeued frem pending_mid_q */
 	bool large_buf:1;	/* if valid response, is pointer to large buf */
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 064b70b..1be6505 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -989,6 +989,7 @@ dequeue_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid, bool malfor
 		mid->mid_state = MID_RESPONSE_RECEIVED;
 	else
 		mid->mid_state = MID_RESPONSE_MALFORMED;
+	mid->claimed = false;
 	/*
 	 * Trying to handle/dequeue a mid after the send_recv()
 	 * function has finished processing it is a bug.
@@ -1394,9 +1395,14 @@ next_pdu:
 		}
 
 		if (length < 0) {
-			for (i = 0; i < num_mids; i++)
-				if (mids[i])
+			for (i = 0; i < num_mids; i++) {
+				if (mids[i]) {
+					spin_lock(&server->mid_queue_lock);
+					mids[i]->claimed = false;
+					spin_unlock(&server->mid_queue_lock);
 					release_mid(server, mids[i]);
+				}
+			}
 			continue;
 		}
 
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..1104ee5 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -421,11 +421,14 @@ __smb2_find_mid(struct TCP_Server_Info *server, char *buf, bool dequeue)
 	list_for_each_entry(mid, &server->pending_mid_q, qhead) {
 		if ((mid->mid == wire_mid) &&
 		    (mid->mid_state == MID_REQUEST_SUBMITTED) &&
-		    (mid->command == shdr->Command)) {
+		    (mid->command == shdr->Command) &&
+		    !mid->claimed) {
 			smb_get_mid(mid);
 			if (dequeue) {
 				list_del_init(&mid->qhead);
 				mid->deleted_from_q = true;
+			} else {
+				mid->claimed = true;
 			}
 			spin_unlock(&server->mid_queue_lock);
 			return mid;
@@ -5368,6 +5371,38 @@ struct smb2_decrypt_work {
 };
 
 
+static bool
+smb2_is_sync_read_mid(const struct mid_q_entry *mid)
+{
+	return !mid->receive && mid->command == SMB2_READ;
+}
+
+static void
+smb2_reject_sync_read(struct TCP_Server_Info *server,
+		      struct mid_q_entry *mid, const char *buf)
+{
+	const struct smb2_hdr *shdr = (const struct smb2_hdr *)buf;
+
+	cifs_server_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			mid->mid);
+	mid->credits_received = le16_to_cpu(shdr->CreditRequest);
+#ifdef CONFIG_CIFS_STATS2
+	mid->when_received = jiffies;
+#endif
+	spin_lock(&server->mid_queue_lock);
+	if (!mid->deleted_from_q) {
+		list_del_init(&mid->qhead);
+		mid->deleted_from_q = true;
+	}
+	mid->claimed = false;
+	mid->mid_state = MID_RESPONSE_MALFORMED;
+	spin_unlock(&server->mid_queue_lock);
+	mid_execute_callback(server, mid);
+	wake_up_all(&server->response_q);
+	release_mid(server, mid);
+}
+
 static void smb2_decrypt_offload(struct work_struct *work)
 {
 	struct smb2_decrypt_work *dw = container_of(work,
@@ -5389,6 +5424,8 @@ static void smb2_decrypt_offload(struct work_struct *work)
 	if (mid == NULL) {
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(dw->buf, dw->server);
+	} else if (smb2_is_sync_read_mid(mid)) {
+		smb2_reject_sync_read(dw->server, mid, dw->buf);
 	} else {
 		mid->decrypted = true;
 		rc = handle_read_data(dw->server, mid, dw->buf,
@@ -5522,6 +5559,11 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (smb2_is_sync_read_mid(*mid)) {
+		smb2_reject_sync_read(server, *mid, buf);
+		*mid = NULL;
+		*num_mids = 0;
+		rc = 0;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

