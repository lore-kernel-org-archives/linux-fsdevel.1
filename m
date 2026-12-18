Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590649;
	b=4LjbBUVR9620W++j3o676YkqZwbPhH5HWdoDVkAl1HagdUQSj/lO4Bhr/hymIIsLYwSy
	 AXmMqwTkVNAf748bGkKyrAryPqiHZ85eR3VCLzxxCGfcBzCc908/ORYCsRWBIicHPdZdx
	 +ymOwO+3THRqR+/ef4vbiVplfN4XftTZ+g8Nbpvel96paHsCeIN/W9T8iJFjMO++PAl7t
	 AP7GS8JVZN6SPCJwNi/I3Nw91BJNIVA0oPdWx2EUTeCsaZ/defjfZW2f9mzSWgDr3Y42O
	 a3xk2/C/an4sUDQN6NAkPV4XavM95s+zpJkGSkYp3FeTii1M18wsGi0R968R4+hG2Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
	b=4zytAKd2nBioYMJVEqfQ6aG5Vr8pu2g7C+HE7eMxy1SIYC7G3ZOMRntSuqi/LaTOWdgS
	 WBqBa2ptY84KmBj+azlq0HZjiOD4pki55vRpdXia6vJxQW0/AL/3A10ZZFYfbFhLs8Tzk
	 VAqBysnivZYDEioFL/EwB6O+rHDR+roAo5Saj6W9v8h0Aejsgp/+br87OXvlsxvrW25qA
	 1Oer3zXAffAgyYwRHjD2xhl29hnFsRx8xI2FJo6sbS44MmQD3o6qG94z231wBBPBtc5fU
	 xJ25ECj4ia9/LhJYo6h+SX+SQWj9ezgK8ea8BEkFGUbnefiEMreLsVhtsKY04Tu7tkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/bfEJ8S";
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A58606A6BC
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A58606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/bfEJ8S
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-389ac2a1c91so153370eec.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590648; x=1798195448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
        b=e/bfEJ8SMBfmgYNDGlKbRqyTTyer2gl76CRvUarabd2pqHLIMohntEcSLaGg2MsPss
         ZSCWC28/OAn6lAiD9uocoi02aI5AepxI4MwBcYy/O2FSpT5GI1T0pxSyOpKsiG4x9fyX
         XZQvTZxq9iwC/M4LMh6tHDJghl3H5ScHzk3YOziLag2ykc9guTiVNZjT7pP5QxI48eeT
         CefYsAMaJWduqYMQfJrn7aAaSayXA8yczEKCMXAo4yBc8OvsUDbFlaNgIpNlPg504PKm
         /LHJLj4BPhMnWMtNi8IFV/W4th7UMJhD3wS698mxNpkPQ6dkfLl7cPp6xgSIJCssegdC
         BqVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590648; x=1798195448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
        b=JwKpNuLAHvbCa7LdNMd2nnzK6zw7iw/dvBuWNApCScg1guW5D4eQQ9xQm7KYsyHYzH
         Egdf2cPjZPoSLxoKExDAINVZ7DFgI2cSjwTFI48BaUC1A9UZxynWK36V/zAIA9BTiglt
         sWbti5svacxQtJs7R3V6G/oe0v79p/+TR1yDfs7ErFnfTDm4TdMWHb5Kt+RfFKK3DDM5
         G1nfSShM+Bk6OSYMdbIbeJfcoa8Ol44S2/cQ+MFCL/MBuwQMFpdbQlQ+QsTjAvQyRWwG
         dcg8N02qCGceRCkBa5TtOPAvwqh1ROGE7+Ef1alvlKqoxYsgFzAUKuKf+n4MHdiNAbnR
         Zl4w==
X-Forwarded-Encrypted: i=1; AL+hErF9V4ii2i6qn4tFWYbfrXL+p2ogud2BCma9ZxX0ED9owl6UQ8AvpN8UpXAioQwo3BH0GOCYJke9+bMi/1wX@vger.kernel.org
X-Gm-Message-State: AB4q+uFPW7YF3FrTGH30ZZK2C2Eiqu2CZRPKx6L2IfgH0kGjndEeiRjc
	3gBBsic35lxTiZNISThniBtUIaq7aIh/rjZBnEOOm3A6lRBDb5ey39hk
X-Gm-Gg: AZFdTZcqbVw4zPkI3vjZgPU7Nbs5utYXf05bV2I44GgrfPYkgwVUkluX+kKa9Y03yuP
	P9IWfKLD6Dyn3jIWx01E0nCiNFzTXMRSfRh6GSGfihTFJLmByq1vuKsV67uh9TDwCTnYqR4A1bc
	bg7AXlIqkJuBhDMR+qIbE5XUjelgaZK0xn37vgaszKNn/8Sad+CJziSKU9ezQGvRw6O2HiN2cvg
	24D7z5qZPiBs7OEuwYTjfCFLHwdL37rnGPD5tv24RUo3kYzeYzTOo7RNWQzGj9Zh6NXhmRGZ1yh
	OjQj6Uqh980Va/V7Rp0FE3TPiyOd1lENJKrwm9lX1hiJzz94XzvR6/hwPuTLFVZfjxKbH4ic4lf
	XTHKmMQrB1VvNOuVPgXpoyXw/4SFJcXQ69TRGFJ6xYVeu8/0q30gu2VMJ0l3+lL7bX0NFdLIkT4
	NZH7HaLnBOxAV2yj4WYXyqu3GAftLZnQ98qNnuCLvBRWUj90Pkz78iBQfzP8XD69CDF4IwZGbvf
	0u+92WazB9MkGhPmGuQL6yvzWegfq9pPdqb0blb9hvgYWDSFuskHIzB1DLy4j40esaxBouEbUmG
	RxJLQcn9USHNcpyCj7YNvXXVVTQ2Idj2OSK8v6Tbmoc9XWAeAgB2MUvqWPrx4OnxfQFDl/F87lq
	S4RPJvF1St18Zrfy/B0B4q5iLFJSPdyBC1H91FcZCfuiTfyylVIYESS99+I8=
X-Received: by 2002:a05:7300:fd07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a84d759b9mr2199650eec.14.1797590648457;
        Fri, 18 Dec 2026 02:44:08 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:08 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v7 04/10] filelock: reject changes to delegations pending unlock
Date: Fri, 18 Dec 2026 10:43:49 +0000
Message-ID: <20261218104355.47010-5-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records its key before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index c812316fe207..18242eea32e4 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2099,6 +2099,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	}
 
 	if (my_fl != NULL) {
+		if ((my_fl->c.flc_flags & FL_DELEG) &&
+		    (my_fl->c.flc_flags & FL_UNLOCK_PENDING))
+			goto out;
 		lease = my_fl;
 		error = lease->fl_lmops->lm_change(lease, arg, &dispose);
 		if (error)
-- 
2.43.0

