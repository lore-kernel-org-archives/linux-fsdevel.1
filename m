Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048755;
	b=DAuhA79YMI3sGd33p1x1Mu3veBk9z/4Zvqj+sErXflqQ41v0sayFzX6IMVhcosLvwa0x
	 6APSwjSUDMz65pA9IT+FwSH/D+vP9tn5qHkpLALeTZYu0YLnGLPmAmvKxkck1cgp9YC2v
	 0uhf6mvaL1PoBGtv7cAOtqgkIk5CL3oTqaRaXeDtmEwCzpZ/3ELnIlheaycxCtC1MBnvw
	 dcXD2iF6saYoMPqyp45Nm07bgSoa7NMl3UVZRpaQvtksOcHmXHRaiNHCoN2rpiPvx7BqG
	 77FeMAVbpJcXveRTLBSqxTwrYfe020FLF1r4kU6JJ6I8JxBx+vKboKmrgsM4yuxEY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJpaq4/7txfmEfaJeH9QXLspesLMamEEmah5LlVbswA=;
	b=DyoJxJi53CvcW4qFZPY3QCO6ypJZjnneGvKpZelyfCdtTrU3LB1zm3SM0rDFQ90jxytc
	 Ztm1bl6FCw5OKkC3xFJXEThgrGFTQO3CezcQpebB0eEwFHGP0oMDyk2CY7JRbwRmgPu7i
	 xcZTstX0We1uZrOCa17wvYa6sHZ16QxYvEzGMYBmkr8wSh39+IiToJvvp629NQzUVuiMq
	 /dvJQsbsgB72cCUXLDT23Qlgje60XnYAXo8jasZSlKIP9MSzQ5GY0CXL+PEYnTwZqq2G2
	 al6UQlnZn4CEwRBfwVfH0xZJftPpv1/vOE2qQ135xDUSnXY+Jr2mATv+/ghLxUiF8wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Szsab668;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C73B606A336
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C73B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Szsab668
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3699971eec.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048754; x=1798653554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJpaq4/7txfmEfaJeH9QXLspesLMamEEmah5LlVbswA=;
        b=Szsab668WECbiUi0G4qA4AlK5rKkrQshSsUODZGn91uFJr62S/H/NYE4zd4/VG/sK8
         WOQuxgzklzXjVMiqjiQ1IZzzrlKDluLEqQrirpX/1O45JkH61f6Y4rdc5fX5QKHlpMTu
         GmBQISdXUUiSLiWWwGaZ+tKNNpsIRFzpVzPQnYWsUw82suOPbqEVujytiGKjR3lZOX0p
         WEMF1kjJ2onlnI+AymPdbwSkzzPESwMf8isM6z46UHQ/6PZeF9RJNS2j+EbnWGmEnrvj
         hBetEj0xelKHNebx3DHOY7u/PvZsHZoRwlFnxKAnkhkbGeSnPzwycf4+veHhV+gxA2xA
         lCpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048754; x=1798653554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJpaq4/7txfmEfaJeH9QXLspesLMamEEmah5LlVbswA=;
        b=2j5E8K4ThrAEFITipScXoKY+AR8OCtOeF0Iak2f/NDC4Jtt2b/3OgzAuZS1KIqgMO3
         3cIDpTr251Q9oczKNnIE3d4ch0/8Rz5AS8oID9nfHNfAGimrNGS4rE1GkbWxLibZKA3Q
         3p7AkI/vYpv9IkjoLV2Ch3nOJU6+fD2+6FEXk0h2tB4AqRuj45kRvX3lNZQEr4UXhl4M
         NnOZiK1ikNNljo0K08RMBomrXd98HJT14ac6Ymf8leO/41/INjuRB2NKb6iyPcOiTBCk
         w4ppTYiNHpMmxY926manXxlLEPPFA3hdaenHHn8dPdVFvW+Y1+lB0D1HieJ7g6yF15Wa
         S1KQ==
X-Forwarded-Encrypted: i=1; AL+hErEYtHUHxmy/QUdVVgPaZJqGVjAi+oJkAy7eUGsP/3hZ7MxylSd0S2+eEImaDUOiVGwc1uPQaVnQmv64rN93@vger.kernel.org
X-Gm-Message-State: AB4q+uF/eRgS9NCoZJDm5Ur+pv7vFZr/sFOKuIwMROVbEz4gbF3b11Ja
	+FpeNshZ+UeeeOet4mEA8R+HcOlCGUv2DyoYbBClyjrUUpeg6AkxuzJd
X-Gm-Gg: AZFdTZe94BMfYK3J3Ln0QB89AILhRB8DJLqRQan2+1GNT+Akxmdew0ahKDeYq7NSaO4
	BUuT7o9I2/rYNIQvja2JIwcUAJQo6QJCCjspsT7W73EkDdNYwVNpDCHdOHjlQVTpXUh5Pq/51kO
	+MwDfzxb/Oslx3WlzV2KT/zkgX6998h+DbhnkMa+V/mVGziVlJXAbHR5+ehX7su1cS94So2wciN
	LSXtRLa4VJPl6BFQ20Y8Cocv0oBMiJD1jxXyl2QWEqKU4trj3qPRBOXnHeX2GYBr2D5xMe4weY9
	D9U7gGjWw8bb9DVgKO61GGJ5dFrPv1ObtFwj3cFEu/pXNSo7aIxe9NNwfqCdmSxI8r2d3TYFIW3
	RPhyrjRZX+arUjUj7cB4jvEjb8XPCbTN7mBsRNGcMKLViF+vTZ+bSdb+aSZFe5O+Q0r1y/xUb57
	lf9ZgVp/kYMxQhXqT+3GS0JlCwSx9kCr8BuxGn5H2BBKwrdRZ9/qft94Z9gugxerwh0hHSX5n/x
	fiJOZkbRAmpVSbKVgApqPszDA3SC0THncra4l9KflRIYnUzsGw4gCxaCAMbDJXi6/o2nkk8r2F2
	HCSBb0WZcIsjNp8tUTqhnLHJ+O2q/JT4Y+oVXS/fLZW9KgNMvzOhJ3MwauNZfhRoJUT7oqtl0Zp
	tcHSchyht6PYgIOI=
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr8533065eec.7.1798048754268;
        Wed, 23 Dec 2026 09:59:14 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm45791550eec.19.2026.12.23.09.59.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:14 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 01:59:10 +0800
Message-ID: <20261223175910.94103-1-zhuruofan.zrf@alibaba-inc.com>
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
and return an error to the waiter.  Keep other commands such as echo and
write on the existing handle_read_data() path, which rejects them
without invoking their callbacks with a NULL resp_buf.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..5f51fb0 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5522,6 +5522,15 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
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

