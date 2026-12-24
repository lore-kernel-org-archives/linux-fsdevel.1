Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078403;
	b=wn9xTy1ltH8wnMdHq1PqG4l+yH/i6J1dMxsSFFfCpykFOy4qiM7A719A5lhTKNSxWw+A
	 +vEHfCaF3AUojpiD5LOC3NhKVe3N012wmOqU4cvVJTiu6qP8OQbVHnyK2HCCOVGo1gjMG
	 6PK7ls7M2NHwsjHOSIn50mPb+gBU5sYa3tcVO6cxBfLnHNJ9A5RIIZn7Eawf2wphDEqxH
	 RFxdmNdgfXIljIeG1xgzwfLIbOOjt3xD9CoBZU6IGJ19SEn16G4+RtJkiLFBbInm4K7/T
	 qISncV9981swALTAqy5Gqjh+V+1/X1mfrMG1O579W3l9/9HdKEiOM8UrWPtkC4xEuRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9nc54uHNGrmEF3OoAaYDIudwDD3IKXMdsxPn9aXa6zo=;
	b=EEUDcY0IBdvNdZOgs7Ckr23k2iCYFdm5BV9JOLSxGRvpLXvDqXp7cCC2TRr6lSsFmz0s
	 F6Gz9tOdS5R2SMDWW46y/Ojo6JpLt2IQgcx+6ss+5qR1LAJ5+x5ozlXWb5KipJgZNAe0G
	 okOh5ydPc415eS6y6c1Cvi02SU/bS5cv+EmEwtszEQLnN+edrAuwZsRcmSBX9m4/O2Bzm
	 G4LWUkv8FcLpRwlxmoOvpg5UW0P1tySbYwj47gCMz1KeYMGwITGGxljTIgSXZ4nkq/s2M
	 IaffIGff9s/qnJJs0Hjz4v2Bu5l1DbpRZzrIw8g75sc2wvgg6rMKNyI7zJM2iVckMsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4UclepS;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FB1606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 02:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4UclepS
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3411914c88.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 18:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078402; x=1798683202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9nc54uHNGrmEF3OoAaYDIudwDD3IKXMdsxPn9aXa6zo=;
        b=H4UclepSWt2B1FKnOMkFAvhrN6N5JHXa/VEqdjFfJ+YEuVu6fwuyr6PWmZEKe6k7Pw
         iAaol4msEUnelLAZ1w3XIe2n9riP22t1FPwBWSpWbXJW7YFua4Vx1fmPUIfWd0NWbl0m
         oLyIIOma42QDGV95xy/2D9P3dK6EGd/o2w9pmS+UTXVGx3u/g+jsjBtSAVuY2pXujRse
         As2vNbmt16uX5aQGwABzBg+fH6ubv1SVGigw/7LLnSB/w2S1O4fnEISA/Q/dE41Tlp8f
         esoqiNeBgRpf32J3U7/J5WhANb2Cu8lYns8T1prhWX+lZEUWV+XmSbQfjyBAj2UJjbLW
         qmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078402; x=1798683202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nc54uHNGrmEF3OoAaYDIudwDD3IKXMdsxPn9aXa6zo=;
        b=bYtKmBRTsr1G0Hh8h/paQwjV8kVRtkfkU7tWdkDiP2iV6/LUKmEcrrtnDWU3OuSVxq
         73gn/WnXbjNHq0lqo6QpaMVlBIsy5ohPsh7UO9/CE+TtjR2439ilNrjGA0kH2jbZlzBT
         Ynh57kgyILftnuaTzcKbctTCCNRhBuThIU38GVdTI/xJJKjauaWb92tEPMdo7rcHLBC7
         TiVttAhLve9L6iXmCQ/v+pZBwlEzxdQSIQz4oxY2CU5cZ8SD6qUmDE+1KLWjMNE3t1Y1
         FIu1/AxE/iMSX/DolpWia5fdF+Jt9EkXTYgrZqy+eAkfcLMr0CHeWbvPctvlUL/oOTUR
         lTBA==
X-Forwarded-Encrypted: i=1; AL+hErEWrS5wALzZOg8qdpjOcrRV+vmyZAVjniN/FGGVlVYpLaULSw8K//SoHeL5NCcw9eXH2yi+2yk6fUhhxey5@vger.kernel.org
X-Gm-Message-State: AB4q+uEkujpi+CtNTe2sT5uS9JmOMMgaVC60pXdKfsltBjzcGA5gv2+s
	qAMT2BlkC6o50LBUWarVvDj61EgRGHZWzIfnbR3fcx/u/v7ywfTZJhIS
X-Gm-Gg: AZFdTZezIs1pazeFvrYKYbxLPDM3nWr+oIjUgl8fvyRk1/hDk8/DcyujzNS53a4MsBD
	/kv3V2LN0sFNTJCrNjx7hOMtHKPYkH8pyMewQmFF6YY08IiHGfiwnSGaiH/D+9H00Li7nLgA4OU
	gpOi/5gq+R/JyhAzPHB0UF2iv0x+ZGm6jyg3/pKccpKLZ1ZAID2QLMGk7cKrwS5rKjpP9zX+q/r
	7E9et04T2itcsL3Ban7UZhLekEnTK6Gf2K3kAzM4gMiao4ir2bs7BATPHBedrexUwJzSFPC46Oe
	L9707l8jsqTkkakdDOtWYStiaFGkpK/goeGm+6yCrLpqcAIiHoy33BBNPj5K3xMcaZQ+8H4qDyc
	8cC6CHCSAPsQHoAAzDF5DtjRxBpqUQxF0cTj0v/+DiQW+kXL4IwX1QpbMKJs0NO2kwLnZtUlW2a
	4iwvFHej0RvdqDqwyILweo7sbEbJtk0r63dV3mD70RI7aqFOt/qEcVeybwy0GipzXxn4Xp4uPpk
	xnneVMigiF12TPV15MzK/N/+DT+7DKzLTukBpbk5g4AJvvX7c2vkdigkBGYUFDLK7fQkHIjYOQv
	KDqlO96WPZ0SRqnieK7TaF4sqIxbA8reIis6i8O3btDbyd8EKawQx4aXi1X202634BW7iQ3GzKb
	Ikb/244bkMoJ/k/c=
X-Received: by 2002:a05:7023:c9e2:20b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1c9b6883eedmr6581722c88.10.1798078402312;
        Wed, 23 Dec 2026 18:13:22 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm48727719c88.10.2026.12.23.18.13.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:13:22 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 10:13:17 +0800
Message-ID: <20261224021317.57129-1-zhuruofan.zrf@alibaba-inc.com>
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

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..c5390d7 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5389,6 +5389,18 @@ static void smb2_decrypt_offload(struct work_struct *work)
 	if (mid == NULL) {
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(dw->buf, dw->server);
+	} else if (!mid->receive &&
+		   ((struct smb2_hdr *)dw->buf)->Command == SMB2_READ) {
+		cifs_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			mid->mid);
+		smb2_add_credits_from_hdr(dw->buf, dw->server);
+		spin_lock(&dw->server->mid_queue_lock);
+		mid->mid_state = MID_RESPONSE_MALFORMED;
+		spin_unlock(&dw->server->mid_queue_lock);
+		mid_execute_callback(dw->server, mid);
+		wake_up_all(&dw->server->response_q);
+		release_mid(dw->server, mid);
 	} else {
 		mid->decrypted = true;
 		rc = handle_read_data(dw->server, mid, dw->buf,
@@ -5522,6 +5534,16 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive &&
+		   ((struct smb2_hdr *)buf)->Command == SMB2_READ) {
+		cifs_server_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			(*mid)->mid);
+		smb2_add_credits_from_hdr(buf, server);
+		dequeue_mid(server, *mid, true);
+		wake_up_all(&server->response_q);
+		rc = 0;
+		goto free_pages;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

