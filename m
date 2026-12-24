Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074958;
	b=1PGpxP1fXI6uYXvg7Rg8eSvuKvlbPRDJRnrWKb+rTfqlI3BWwnPwqb672bxkc8bnmmWI
	 Y3S+8Iq/nvQxri3u93Q+FoY1sg68dVaR76o6BpU5LltkWjHA0BrJAzYZ1SnyIKOON9N43
	 GA3HOkM0KbxuHk5fV2OBcEwLoLZSJzMff0fTqXQr9oENtiVG1FrH62dRJZw5d52hcUU8q
	 u7jc7Apw/bwHbywleVDLrH1o8mjwB365LeRo0n21/33s/o1EimzkQ9jfsN44Rzc0i7TTm
	 O2cZgDLMi6gyxILqcpmz2YkweH/e22cQ0HK6XnX7GLjWSBstXRN/ToQ4hNGMIw8OoYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Byqa6Nbq+3HPuRmqBSETc/LtKOAOKmL9cGzaCmD6/oE=;
	b=C+uVooHQYh2eJPRQiKV5gBBmhyg9v052bScEaUXZrS09Lik7MJk/mLD0bEbnsVlxlRyV
	 4asXj03EyTBkGrTSszaEsoeqCmqmwnA8NE2jqrouuDrzaibBW6GJ/oLn9kpJlTskTtyok
	 0pRsYSIYK2g18mVWgw+nRCVMxluPHsOL8SLiDFTT1NIv54YvV08LsVaOazmFjINsgj7xa
	 MfSdHlu1v3M5xqjyLVzABdkijkr+xoWLumnb3fvcgp446TOfvT71pzOp+5uULUMbOQaGM
	 byAMbGIFJSXs/eh96FxSG/bmrjgKfeqZtU7kJ1GTmOPDFLOvkeHEaa9VUcpRWYwZSCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1mvkneY;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F8E606A680
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 01:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F8E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1mvkneY
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4658948eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074957; x=1798679757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Byqa6Nbq+3HPuRmqBSETc/LtKOAOKmL9cGzaCmD6/oE=;
        b=C1mvkneYgKOB5K3MOqRf4rpke2nDUATqjQMufnNQYVi/OwKGbzTSiGsp8xuIsPV5y+
         J7Wzy/ipS2xmuFwT3b2lFVLA7WdFGBMTdQLHC8ypeztGZvScRL+Wmit2Bt73gAwlhdZj
         M4QUs3cJgwK0YBoF7Pc2X3ztgd7Qgc+vH67Y5uc9c8XwvdAKaauSpLT7i7O7QDtOP3cs
         raIrWlBdwVY5UEyU21xEa3SjQOzlph/FdZjMjP3i1dDN00UI/NcWsy30JLt6U4oBZAWq
         fYHXQesOd5gGfgaZk3T2CQNp4kFgRWjVjh/JH2M7+6RXytpsV9nl3BrbGL55ByHIY96W
         pf3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074957; x=1798679757;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Byqa6Nbq+3HPuRmqBSETc/LtKOAOKmL9cGzaCmD6/oE=;
        b=YJtA46IHTaDqv3RgtrblCDHrN7izEdFex+xxxSY4QDbSPByDUXCSWW5VtsopqZE50h
         GClEJQI9eI8fOApaYGsWE3lBMEFLn1+g4FpLtt7WIVUVNzQ37DWnM7wF2KUktK19zuu+
         JC72eSnAPkr8CydQswh2zg+VPKrfgvcLqwfiCQL8/+GGdWrMnwyV5maALv8r3ejs8o/n
         WEoCjCiPvXhFGZ8H2ecPpYNGssy9ApkTDewmk3kWB23MUCCHonSjD+eyUApbTVXBo8iO
         yEPQOXn5cxg8lSMqcawi3u5NFR52YnZDN2WOHM+bXYLVW3uSmCnYDpTe7pRwK+G5C5Af
         QK/Q==
X-Forwarded-Encrypted: i=1; AL+hErEjFBCI0dxIebywhWfNmzFHHFIpw37OXgb6xpWSOdNoDyazuEggTVCuIXRvgnddanI277q2Sbyt0bHiK3ff@vger.kernel.org
X-Gm-Message-State: AB4q+uHVv+FSgdL7K9UtXCUkEEoMaxEi0ESAiojxTDFnyDaOJhTbfQ5s
	74YSwIoZF5O5V7zJQCwm14tXiIioO+ycwGmswsXXpJNdYy7Z1QDUstxO
X-Gm-Gg: AZFdTZf+845EQ74AlGdlYMwxZAQXBdCLe3dJj65IbVHLnoxee5qkm2Yu3AZ+NooTRwv
	cNHeqpw7MZ/5ZRVwpVUiw5tSqKCf5zMJtpuBqb+HN0sLsLwxRTupll0Jo3jWXKStGCDl2wxp+vD
	FI/yOT5xpaklnAFRKmUqUJl48npRpWWt+UNdvUM9CXXuPJI9yqbGDuwDVFfiytcXs62NQ9v+Fuz
	dMCV1ButSTKCzpJHsK79uolKfX/BXRsefU6iVjxLQj7BNHnWL1gRTxm1ryV5Y0Xcq2jcvKwLU4/
	8JLEYoQk7uq5aXCRc8YcbG1wWrTzQm3bcNM7NELOY+P8EnLn7MoijBuOWoiC14Dp6FLZ6WN2uTw
	BOAYzj4aW4Hr1hE0Y4JWgJpzO9lDW7vm/YhOItrtsokyPLGF24LprT8aNnVmgZUkybHSRuxF7gV
	elGVbT35aVBN4AtSbTZjoNZFEruhD8csItr2XbXHGIqLs6DjXSrwaZhKfYcOKSxA3nOyBAqUUk1
	18ml5chMyr4ubyPYWLYA4JFJKlfgEPLGnT4kEgwVMSXdmlrQU3kFNGIyq8fhuRZAHR0pSWNAc31
	riS2QVSYSemmXuI6xLMLyfA4C/Wk8HhRpyOErXRViE4nbwvl1jm8WSWgsArRrKPR121Qfa6J+2K
	iyrXFbrURn7ebUVI=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr1948533eec.23.1798074957201;
        Wed, 23 Dec 2026 17:15:57 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm16078076eec.0.2026.12.23.17.15.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:15:56 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 09:15:53 +0800
Message-ID: <20261224011553.59370-1-zhuruofan.zrf@alibaba-inc.com>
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
 fs/smb/client/smb2ops.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..02438f8 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5389,6 +5389,17 @@ static void smb2_decrypt_offload(struct work_struct *work)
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
+		release_mid(dw->server, mid);
 	} else {
 		mid->decrypted = true;
 		rc = handle_read_data(dw->server, mid, dw->buf,
@@ -5522,6 +5533,15 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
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
+		rc = 0;
+		goto free_pages;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

