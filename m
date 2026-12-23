Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045317;
	b=UnppnoqYLT01L/TeDfMpfy7ZVcy13jKSNnN1LXwVq2zGRi8gmvQ6+o17ifdo0V6i46i3
	 qaukic/+JdNIpz/jqcvJ/DLth1GDPEwHyABFU0wgZmzXG6MqNvJhKpAODEQcfUEBAuCAh
	 c6tcESJPn4RTrts/Dlz+3bmEEnhXWEm5hDnUHWZVJbdP969aWsQlE7+NTJc1Nynt3GYNe
	 ZbbIXJATzmRTrb3UdzMSCkJKXKb8DXtfi2YcHQCRL8p+XftxQPCFsLS5RwNxpWCQFFYAE
	 voejUUTi4RXo1smkxz2Lv84sKpLeS4/M3WYDIs6R0J3D/SIU0uEUWMz+O5YP4lzf6Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cEC8umT3KaVmoRjPLYY0xsQ7bP87sAoL5U+tePCEBU=;
	b=JiQ5/3o+40YLsBMTRWuIMpaY6DfwH1GA91nGRL93zM3GgY/EpP+RwrwA2cFTXcmimGRA
	 FNnYhLQHCg8CT/bziJupiZxK3KldlpYHEygvO9bJIx21Drmp+C2v++XfLNaHM0bJ8AMPG
	 cGfrtNLLzHwxjGssPV9j6IETE1F4pX7D+576JNyPi6F0lgi3O3ZA9sywgS/BcyLIso0d8
	 DHSiyktunTaNmr2Zr8Joe6ITPgwdSGMa4EvH+m653xm9paCNbI+paH0vqi+/S4NqdJbeI
	 svhtB1faG1PU0cPeoVpPuabDDbpDPE4njFj2r5FoE2KBeR+C5ff5Hd9ILvOfO3IPMdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblsAxpi;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA718606A339
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA718606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblsAxpi
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d03109f4cso2910976eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045316; x=1798650116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cEC8umT3KaVmoRjPLYY0xsQ7bP87sAoL5U+tePCEBU=;
        b=XblsAxpiAwNsBmoWll8xmMCOL7ZoeCBwZuHdxQlcztN2X79y6UuVbcxWRnK8xhfJev
         9FzeHqHGpH2md5MpmUE8Px7qX9xAJYDaiEv6AtYGSn+D99YXoTgpWZcBxocjwsZBsyGA
         LaDZwIF8s0wrHS2SDA5cmV57JCfENHTpLlDVI2M6xFN1MSBh1qItDroVgGTL8aD18Uh5
         cRKzkD9A8IW03RnT6pcwM+rL3gQeYy0fE6chrtXsmUrNXyZglFGf8OcwGHbOSEXQzhsr
         YF5Pinbl56p2BBuhltr6TUSEqKtrQPH+OcUQZwo0UpbHvo3TEDLG1T2KdtRiJvUflDf2
         By9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045316; x=1798650116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cEC8umT3KaVmoRjPLYY0xsQ7bP87sAoL5U+tePCEBU=;
        b=y8Ly4Jm+WqNi6+UJrqxKPIlQvLgWcZJT1WrXhcTA6BbeUD8zCP52CiIKxd9LwicDVK
         zHLJ13qZNdWi+hlf5LPsT3MI5anxxxUqlDCmOsBAd12P7WAgc31KLXxuC7jzsdc4SQCH
         rRRGMBYwj4QlywJdh14hltJB/QUoXKMRQKNTdeZNfs2hsHTEOwgPqCJEmHft7FdyM5kK
         ie6+lsvWZ/n8zOX+IEtdmkrazfHYbFCBarPTUVtKCklsjxx8L31zGLrcFmeY5WE3Jehn
         oGUQ7iCwXEZt2MOztKHyQoOf6WFnoI8QHClI3Txpx8OX1r6UxCrJrW4BxNoNshMJh7HC
         JHzw==
X-Forwarded-Encrypted: i=1; AL+hErE6s5Xt3GqTR7siCxAIO8GfC0ZNw2rFHuGdnelUnTHVVhVesisIC/3+D0wHOw3+OKt9wGkVSSHj5NLVhi81@vger.kernel.org
X-Gm-Message-State: AB4q+uFfwmzzRiUeLcXFo6arLjUTGB19+Q8xBNcyTJfPbHySAeBxRhAH
	gahmAdOT4K63sFC2SvsFtyZukUv1F3LqFn/XD/M+av3zs0AIKpWnxocv/P2XF4oFIyiaIokk
X-Gm-Gg: AZFdTZcM3d26CDAp1glFVGk0NSFzHuy9PjviFD3Yv0t6T5SEhoV1dOdaRJZsrIaDDIX
	vkNeOm+DLVJUGnMHO8t5aS1QF6Z6JwDacY5RHTyiQf27xPZU3W0OexO5M1YCbVZa1qW/xZX2th6
	CBSEaf8nrvbHj+VUgA3SrlBhN9vr4526Mw8z8poORu5ujWbBxM595hnGntrTwuwmE8qEsuJ+i/J
	wlajVri0/JtDY1eDPM8FRFUc03SBIEAZgvhqhD1ON4on0+OfMnvB7OxDal1E4HDlSTT2fBdJAmq
	35vBohYBcIhrHAnJ0CX2Wq+nKUqnDb+AI2aHPhGNnp57YRnsnH5tUAy5vhcD1dHHUfdDLwNbgJB
	dTSju5iyFwJrJX/EusdP/bypBEtwCh1LniTX0pY4deA80Gz6wps2yL27b5VRDv6jmc6kub4t/de
	mJbvuPKdLLimxIrmYkJyaxkbCTViUAo05smK0VOWc16Vn8Cp1heJ90pnVBIm3AJ3SmFa3L3yXtj
	aVy8ekiEHpJmfVIcUsKNdDj0Ovixdvy9Txd1CTN0JymAj//T0EK8sbr+BiAqksaccdo3xepxyj6
	9w6txThsOFkQY8KHZGKB+knF+mJmPJbRjPpBLCg86JeJDvh1w3lsyfUruDeG8WArABfQyd9UNeQ
	eFkYdm6RvFh9a/5s=
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr9230099eec.2.1798045315366;
        Wed, 23 Dec 2026 09:01:55 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm4575123eec.1.2026.12.23.09.01.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:55 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 01:01:51 +0800
Message-ID: <20261223170151.75573-1-zhuruofan.zrf@alibaba-inc.com>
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
receive callback.  Otherwise complete the mid as malformed and return an
error to the synchronous waiter.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..21e9fd2 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5522,6 +5522,14 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive) {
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

