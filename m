Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322371;
	b=ZqNML01UHB2bNuBh9Et7qjgfM+xrdOvq0vl9S15EXwOSzUXcNbGENsrnZ1zjoNSvcuUj
	 csoaj+X5OaHrbSqWggUo/rDHXUVBlwfU1Olg93460UMBHYt1Xeyr0KV6O9eTZy3nstV6P
	 jL/CzSTuLnzEmYRUpbeiX3FkjXLmKtjluY1NmHg52x5lczNcCDkEPTv+zSCTick1qJrdB
	 QnECtLnnU5mAn1IkpuZt+UC6EegBFBltpLaSjYuHMqtks0rgdAxqLVjhXbhI+LTgpoPQf
	 nFhZ4uVoV/NHgAYPCbiAdQB1s3dEZFLDRml8d9ZbnYlV71y1FOVzgFIPZrZ1UeG2gow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
	b=HlTjBDLs3rTub0GFdtqUjRsGamNTMJbp2Ji18rEzJSbw8N9QoVp9ntL4XyxdzDnvek/j
	 MqHZ/E68NAn1vc1zSAG9ZAlMlkbfTdfeC1sJCNoPsHbc+SRKjrPPT0WBQoaZxBq5PBAbw
	 AWGh2TtfUk2BvDrpksgT1HxIMprXBj8ejjFeWOHA/RNtZbl4whqKpuWLX4CzP2uTVspoD
	 bcdR+VekoIzUuAcikiIj8BDiOHXAM8wFX0KKj5fpH6exDNNMU3njXGu5C+oeiw3zM5kph
	 W20ZZFgYzfpi+gUfheOBOM3fFaFojMByugH8BcYm+ccap95esHkV12kIg4sG1D+i1ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb635R+f;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D32606A69A
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D32606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb635R+f
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so88170eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322370; x=1797927170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
        b=pb635R+f6DFdABWzAguiLzqmZGd/PRCoRCNNBY80hI8buDpqqGSs3YZnE6+a6cm/s1
         tLaV3yAhc0B5PqSREo92UhjNXcjRPxdzdr2tXMdTC3zUHC0QQPCt3c5JQi45kkx9fQpI
         NcoEqEsz6JwTVOjfyj3x2m59agat/TeFamcsUFzGM5eDyGQbEzCmiYbd3TXZPJtp9r+K
         bP2Vvf4yIfNPAYb26LY25lYbz1msu6fWCuxwszd4WjPnUFcM4/R+um8+iKDSV7q+LfRd
         Jmt8Tj6RjiKumkmde1axgnTzfy7i0/W7KHR+tvOCT2lwjfYNXjotYeq3/FoR4cL16Yvy
         oSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322370; x=1797927170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
        b=vnUtZEmjl9TIPiqTziLo2kfykOATUWUyPLymjQYFed514GvNGMyt/TANf2T8lQirp+
         4LyUC6cQSFxSDf3w136JYx4BKg63k0q/83XDCDJheN4UuWU1Z2wXhY6sG+/ttZj/72rt
         1tv8mf0kBDyEJyNzsqsEC75bUZ2qrtUSBjEZdqMSG30YWtmSqzFy7LZ6bL/K1RX2RgAt
         Q/nMDsx1hVmGYQEfSf+33jNbi1ezu/AnZDOS+b5e1buqUdGvn4MQDAYik1kYe/Ix2fML
         eJrpIMzY56X7xk1qFPe94PAyEjejuM4pYXHElepriSw+8A6nUlX7ODD7IPA6/ryODnab
         s9fg==
X-Forwarded-Encrypted: i=1; AL+hErGU6sLybzyYWmxx8mZvQ4npxA8JH2a3sq8bWT+KFboKRMIHEK//zxgB+wwbqgFzCEzIMbolI34H654PpvmE@vger.kernel.org
X-Gm-Message-State: AB4q+uG2tFjzznNolgGY1cq2nNRWFGf6cZkYaKnsY4hWv2AzBUTA5GKx
	w2gL8gfS/bccVO7MKN+DyIuKjgEOa+riADu/915o4UhRZc+M5fbYVYSN
X-Gm-Gg: AZFdTZeazXvlzgYLymOBpHrrcgXcu6Ovbs1MmelFgUskhyDtdMjD80iOCR3SB9BuHGy
	WN6reYPmsU+aczPU9t7OxFv7w8ckZZ7HfnfeO4bzgYhnYqKRJ4bpkNJJaSbqlIC4eMJx8lekHRR
	YyLljFqmwaarVy074HAZFS7x26ZzJ5I0v8x4la1hGzGr9mto1KjZLF37Pu7dN0KTmIb/QunGlWC
	32iEBxusA0MMa2dBZ8H9OIAXr7E3Bz0v0Ov4odR3oA/AaQczoJt29UEqWA9uzi1GZlMz3LOOl/K
	PS2yyie74yeAM/2mO8t5JUcA13aoWasUI91xSJeTag8xQfLntOue1h24GuQmM9SX5NKsZ5PnHN4
	CYmaWMa5hl10GAhtrJyEeuYRvDUUOeOB5A+dQh9Dgmbv/sj+iA/R1wdWh/gC4Qv46nt/sXHzVso
	vBAzeW9nj+M+stJ/sMjrPSB9/udKsHmaxI8c2eqxz6z2FmR44rnNcjO0xDf0F52kWOOHNiNcEeD
	HrYO4rgfOXkkRNGzFKTJavPXUWlxsAqkLV/UjD9forsGX+61dlANRp5XNE67ZZj4cXzdDvSyYaM
	HKfpffi9sC6G0ylrKzEwAm/kVVgwwK2JG5cFYAsUUL8bqoS4oMDZIWUs1Z/fg20VJRzJZDk+7nb
	Ph5j0Plcu8YSfgCmcIlknUMePHCf3CdH+CbKKsq/nkAJOSty+9RCCRS/w/AY=
X-Received: by 2002:a05:7300:4350:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389fc807428mr11348435eec.5.1797322370124;
        Tue, 15 Dec 2026 00:12:50 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:49 -0800 (PST)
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
Subject: [PATCH v5 4/9] filelock: reject changes to delegations pending unlock
Date: Tue, 15 Dec 2026 08:12:26 +0000
Message-ID: <20261215081231.96219-5-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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
the removal path, which records the inode before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 640117dad3ca..62d89d133ef7 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2085,6 +2085,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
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

