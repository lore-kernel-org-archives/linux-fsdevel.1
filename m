Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081578;
	b=pUomfg3i6BO605bm/cWapALxRMhyQhiDAKCBW4CuyFGdOO3AIdHipn3ZCmsQ56xgdYo7
	 bqtPQYqRnZ8ai8tkGvXZJtctk2UPyq7hEchbW7YcS2BEnCP+PMNuMye71v4wBfSg9xOae
	 mqcXU633eKvn/6Coq0hgGmelq/00SitGPmFF8QzoZ3meMldVc80wFRou4r41+fNDodZof
	 6u5Juy6avol8yAV8WNOcmREBygha0+361cL+CyzT36KScLOjKKZfGtUG2SM9w1tQSt/Dy
	 SzykffseWwfzIWXEoaWjVemBrqvAU60gdhVDlBo9Gv0gvwQfOyS5sCNdMo1rqa5yrpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+U5tdX4Enx2LgzH5yb2RuSrscXj9xWataorLiPMxjuY=;
	b=znIWw1tKjTUSRvkOvsUmMM4lNmPltvbv1nKDsfULqhNedBGyEYcHGdy9FVIxScqi+0Mp
	 1Fvx+4vmALUmWZzcwJwsI+oBtexL3Vk2Ha46LLnaq9pGpdZBmvdmSLmsbKhkNWtXuVmxv
	 TPxvRKn1Yl7OGw7p3QgoZA2vdzpYp5jZgs95ASFYy7xdkd8AQFLYjUTYdqH7sTwMaFPsO
	 EeA9SNvBuImD50LE+rSEq1BBjUlG8/9kZB5t7M6Gt75a3LgFUPCw0bxw/n5fpT8YLc+3s
	 VKs+f3uBSqsYjHHqcA2WJ+faDORC9VhA286f5YJ3rFxBb1clOmSWR879vszeHdzaVsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwBVme3D;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F85606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 03:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwBVme3D
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so1452197eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 19:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081576; x=1798686376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+U5tdX4Enx2LgzH5yb2RuSrscXj9xWataorLiPMxjuY=;
        b=NwBVme3Di5s4avQwqmsbvs4pMI+WSG+n4q7lgcvUximKAoT8AiCxZmamqv65hAcZX5
         SgWXYw2mRNENE6RVLi4l3Kxit0YwEL0saseOlpqxfb80HDBMAzu9zBnRtVpuS5wIOFjr
         ZdgezeoEsf2WWK6rU/WZ/7h4USaQqX9X14mttkbrqx3LA1lo3rRt0Bdj6Vf+kALLH7CA
         NZsDF4yIS9Xq1g4PiY6M353Rt1OTD7xtsIeScWRMlsFzp2mc47ibapWtTcC7rNvYdfke
         vi696F2G7diqbrbETRCz5Z/m9GhyxP/HW0urElVUabyyexrC77LNOlqrcEIpK1sNOR4y
         Y4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081576; x=1798686376;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+U5tdX4Enx2LgzH5yb2RuSrscXj9xWataorLiPMxjuY=;
        b=kHepRajWcbdGXHgjjGnBu8GdyFRczkbVa8ska533kdIl55ff9l5jiZwxzP7ILWvDB9
         arUwqgULiW0vAjZtxsPVQAyzB3Jz4vJawNUWfGY5U6BRUd868Dw9UX6RvWvk4VUs91b+
         P0e/xedsT++JhDvi3D0EW1FbUm2PjBRC2laS2VupRyOHkOhgKaJ3rRjZuGq+uM32THf4
         Mz6PIbUZgh7BN83bMwCpN7xRR0nUdve4j0/Mov711MaLbsqFZnR5/iyJJsmUZNvn+WYS
         QN8DJGWNg1wxCXtd7awxbeyivKoK1ziy28x9cyhWG+5MsfxDu6oN/gTe5IUDWjJ7FiYE
         E+0Q==
X-Forwarded-Encrypted: i=1; AL+hErFSDuJoD5Ggg447jERF2lXL5/B0Db32zSL+OPYcc3v7MWhGiFvGYHg6f6wnIAVcJk32AjkwEfSyxuzeTTUO@vger.kernel.org
X-Gm-Message-State: AB4q+uHlKAC4TLfVZNaHWc97FBee9BgUWWcjRfz4fliv/Twhh8C35xon
	/l23gLbFIF34qzUWegC45wzRDf47bb/y085tZV0QCg1BWSQ3/f1yVcVl
X-Gm-Gg: AZFdTZe6SnK7PXEYdq10WapCltEbs5XBbcSkUWZryEPvqrT3l5W5h4ApIi4Z6EUNo+8
	jwILoHJbVHpeYaE+rjMEhmGYaSizRI613qxbzMfAkd8yj0/+OIvzYtckj/RWLKi/+ZYzU7CF+IR
	ew+5BcOv03ZHTh6rP4UlElJlGmFhm1XcozYCr6rNOGKXfsFWO6Q4tqCIiOYzvAJjPKBk4E0Qdgg
	mZhAg9THuT+RulcUKaOtDYvqzliaJKk1uTLHmpkX4UhoKV0kXKWAfmCNO9V4bqc1s8zgcHT1RwV
	BAn/t8UWlh1iQaNfdVaSOLo8oJwkHLrGvvTegsixlZ2avAEni6Bsfn1sCasnGZ8HWaVdZE6Mxgt
	4Bk7Bi93fG+vCsd+Gb100qqJmahWAppndbP2UQv7TtizD8jx64oYCK+LBStcP6PFM00Hw/luOmJ
	jJNmP6Zkc2ht2h2WP3H89WzlMbTaL4UqcXirkmME2M/Hyj99Othz+iQtsXwayIL8H+pml20T3o2
	VBaNWlj8nzAmMLPKe6v2lXx9v6fKhS1QO1ES4ww9e8vCATha/xTcHV4b/AMnfLZoBRVVDaZZiku
	F4t5EbxZxJZ7qkN3qvPZ5USC5Zc9wHzrq/kAi0mK6y7vlmnccLmNtvtbjSk6Vg3CwigSYv2RyzQ
	d2IncFfciiwBn8hyM
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38b278d06afmr11202240eec.8.1798081576466;
        Wed, 23 Dec 2026 19:06:16 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm49079970c88.10.2026.12.23.19.06.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:06:16 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 11:06:12 +0800
Message-ID: <20261224030612.63253-1-zhuruofan.zrf@alibaba-inc.com>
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

receive_encrypted_read() assumes a large (> CIFSMaxBufSize) encrypted
READ response belongs to an async netfs read and passes mid->callback_data
to handle_read_data() as a struct cifs_io_subrequest.  For synchronous
READs such as the related READ in smb2_query_mf_symlink(), callback_data
is the waiting task_struct, so a malicious server can make
handle_read_data() write I/O vector fields into task_struct and corrupt
scheduler state.

Only route the response to handle_read_data() when the mid has an async
receive callback.  For a synchronous READ mid, complete it as malformed
and return an error to the waiter.  Apply the same check in the
decryption offload worker smb2_decrypt_offload(), which dequeues the mid
before calling handle_read_data().  Keep other commands such as echo
and write on the existing handle_read_data() path, which rejects them
without invoking their callbacks with a NULL resp_buf.

Record the header credits on the mid so the compound callback accounts
for them with the normal clamp and in-flight decrement, run the mid
callback before waking the waiter, and wake only the mid waiter instead
of all response waiters.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/cifsproto.h |  1 +
 fs/smb/client/connect.c   |  2 +-
 fs/smb/client/smb2ops.c   | 28 ++++++++++++++++++++++++++++
 3 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 15123c7..b9e98cf 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -133,6 +133,7 @@ void cifs_mark_tcp_ses_conns_for_reconnect(struct TCP_Server_Info *server,
 					   bool mark_smb_session);
 int cifs_reconnect(struct TCP_Server_Info *server, bool mark_smb_session);
 void smb2_add_credits_from_hdr(char *buffer, struct TCP_Server_Info *server);
+unsigned int smb2_get_credits_from_hdr(char *buffer, struct TCP_Server_Info *server);
 bool backup_cred(struct cifs_sb_info *cifs_sb);
 bool is_size_safe_to_change(struct cifsInodeInfo *cifsInode, __u64 end_of_file,
 			    bool from_readdir);
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 064b70b..77648d4 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1003,7 +1003,7 @@ dequeue_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid, bool malfor
 	}
 }
 
-static unsigned int
+unsigned int
 smb2_get_credits_from_hdr(char *buffer, struct TCP_Server_Info *server)
 {
 	struct smb2_hdr *shdr = (struct smb2_hdr *)buffer;
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..8a9c703 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5389,6 +5389,22 @@ static void smb2_decrypt_offload(struct work_struct *work)
 	if (mid == NULL) {
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(dw->buf, dw->server);
+	} else if (!mid->receive &&
+		   ((struct smb2_hdr *)dw->buf)->Command == SMB2_READ) {
+		cifs_dbg(VFS,
+			 "Unexpected large encrypted read for sync mid %llu\n",
+			mid->mid);
+		mid->credits_received =
+			smb2_get_credits_from_hdr(dw->buf, dw->server);
+#ifdef CONFIG_CIFS_STATS2
+		mid->when_received = jiffies;
+#endif
+		spin_lock(&dw->server->mid_queue_lock);
+		mid->mid_state = MID_RESPONSE_MALFORMED;
+		spin_unlock(&dw->server->mid_queue_lock);
+		mid_execute_callback(dw->server, mid);
+		cifs_wake_up_task(dw->server, mid);
+		release_mid(dw->server, mid);
 	} else {
 		mid->decrypted = true;
 		rc = handle_read_data(dw->server, mid, dw->buf,
@@ -5522,6 +5538,18 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive &&
+		   ((struct smb2_hdr *)buf)->Command == SMB2_READ) {
+		cifs_server_dbg(VFS,
+				"Unexpected large encrypted read for sync mid %llu\n",
+			(*mid)->mid);
+		(*mid)->credits_received = smb2_get_credits_from_hdr(buf, server);
+		dequeue_mid(server, *mid, true);
+		mid_execute_callback(server, *mid);
+		cifs_wake_up_task(server, *mid);
+		server->lstrp = jiffies;
+		rc = -1;
+		goto free_pages;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

