Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322371;
	b=4vHsFKHOBBlV75gxgPuCNd2P2gRwCE/JKpVcLgajG0HlWUqbpqRUz3Ncl53zgdFF5oC4
	 +QehnX0wYmF+/vqoVXOpFkZvT7WVW9sifn41BYYhpuj7a4m3vwe/uFIBLsS30A5rr9460
	 SyNaEgAt7r8JfAYwKqzB0yZU6xu7it1NSwjtx7yLxRwcez+IJcKCygL62eN/KbWh6emXf
	 UkLp7Lbv4wsxPP3521RROUwKEHxHIW1NU5E9QvRkmG+CDH1AIuBWCQ9h4icEjkTYyyic1
	 4UVzYcfEMyymmfwqG+pWMOYTBKMW2ILGPFJKP4qNaTmQlC6qCgcbhKerGxuyqs1POzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
	b=2u84mXWE8TaN5RO0TvMXR09Brwofb7kXw2ct2E/+8vZ/kiDmvIGDoiFG4OkJw8raNOL0
	 W6/1cnuny6QypCASTexd6Kf0Otj7lB6kurFpf88Bs3HbBENFLlbA2DgLA6TV1l4PyFUUL
	 hBv1qC2IQPJyfcbjFSyPGkYuiCCpfr8htlT/6dFKPXUqchuWLJOWlrgg+R9zJmHd5PYcF
	 BmqJ/iNsAQ7xT3Sb8taGpBha0Psa7/Buy2I9/2H96mV5bP0IhrK8CUa2641UPWA8BrGJz
	 JpLQ/VxAAxkq2j//2wjZK6mnsci+N/VRUGpqPppGEYQEJaUKdcyDyP99g1nLGlmrdnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKhYdWX9;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D4C4606A322
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D4C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKhYdWX9
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so89315eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322369; x=1797927169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
        b=AKhYdWX9FchYIWQTPvMTwDXEbXPLEtOnf8rw5vnuYN+/lVdQvY8fR4JQphXh0aAhhf
         xQVAiZXCZZq8/Wx4JFnhqPBKrovJEVOlXYLV+du/fsWoU69y0uFXXCMMiOyqr3LUqetT
         SH1/1x4epU65WFXLmQ+BQEIg2oZPepuZQL4JO3badk9wteTsRB7MVqb0lHZ8VwgTPFBY
         hJNM70pJafKAHWl1w6TihQ4zYkSLVPPqJZBAxZbfsi+Pc9yZqL2B78OgRppH9scH5IUG
         mfi9e/M2p8vHZ/9/l+lRm5vahvTjF9D1t2F8jWEl6KcTH8FuorqU6dtdIfcjXk1k1ZzG
         mCEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322369; x=1797927169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
        b=V3+8PyQ2kaDelEbnSRr4WZmzitYbT8CTaNwuG/F+EOFHwm+jgjlkh924TTXQNPEX4y
         cLloi2CbE65Xz84plxTaexVA6cTD9J1UfDPsI9RD3yNfMdk/aNaS1OWSD+vANMrQWoIM
         t9ub5UkLI1OuIpcwCJI82avI0QebizASiey2GrRcwTTVLVbgoaB7yUs2T/b0DSVpSzoN
         oaHTjCa2XpQ7Y3xVzdjf2HM9ewQnXnBFoYZXmt00WFAP+5h7dw38hKOpZ3Fk6syriaxM
         wWFXsJL6amMmSRmHuww+vxlTDALxbN2hOKgW8gvcMusLrvgk40LcqeCkGENQRw42dPAg
         kbwQ==
X-Forwarded-Encrypted: i=1; AL+hErFCVyOcpy7VNRzcQ3UeYaBCrfguYNxtwVF3DPGFQVwKOUSYqudc3wQ4Y2tRCPMJwDPw1MKy/igUoZ85EM+Q@vger.kernel.org
X-Gm-Message-State: AB4q+uEhTMDtvSqO1MfSYKw3wzlvvbc/4z7LPXtq1IUOwp1xz/cRZ8ev
	qtIW9uHBHaqFMnehiVmb2xpOW/wZpBlXmnV7dadttEVyYL3Al2+I5fYT
X-Gm-Gg: AZFdTZfxCu1eILbxUSPMdjAhlvMP1IWUkyreBrCLmVIkmZwH/lU8EqImCdUmpDLcaVL
	j/z9RD71iLsM+f0LvSna25ye1XQnOCcyy1J1kkIcVZuTllusDyCfG4gTW0bRJbe1vldTfIS2EI0
	a3o9Bd/052SYlF6tAT+qnC6BAQWv7PC/qpUEProXER6wffmctCAxHqvqoY5X/eEW6Gw5G/vEs36
	l7aNi4ujmQNj5wHOcCBfKRL2/bJuVYq9w6Ky/cLUxrCUG8j3gnOV/6CRcLh4n9NoHHtS6iqGemy
	id/uIkgSpPHvPeY8hIKFhiNktnmtcs9qhbkp7GqT0E4XVmpADnJkAEduDNqPYJQhj0b46enqUov
	7MYxRzQf873WAJ7x5ZLijKxBm5wixRfDQ0oSDtXmOrpzn/S00uFFtyk3ElgfvlBL0Jau7FYmWQx
	w60IihwkwzOaHxTBb5hk2kQ0z5dZh8GtgGOf9N5Z85IteUWBtKABTuuOShK22KfHIarmYsTYe/J
	NxTE5+9NDwqjFEvqelTImF86hVe4yIZW9M231pF4IWLv/gi+LeoKEziEXsvUMqB8fzR89y58jCf
	X9TvW3DyMweWSh6Wq0O2lrnU4rbegwgZzf11jULTGzqiXFLu67nTO1RGPhUhfVG1MBtTZIPI78i
	GnLr9VYUKxSqa6zRlzFBeEwMq6zj8BqUoI43IbwqxRFp6bd3fQE1DQXVI/Fs=
X-Received: by 2002:a05:7301:5f06:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38a40ba74b3mr2018892eec.28.1797322368955;
        Tue, 15 Dec 2026 00:12:48 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:48 -0800 (PST)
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
Subject: [PATCH v5 3/9] filelock: block new delegations after a recalled one is removed
Date: Tue, 15 Dec 2026 08:12:25 +0000
Message-ID: <20261215081231.96219-4-dennylin0707@gmail.com>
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

A VFS operation waiting for a delegation can see it returned and
restart, while the owner obtains a new F_SETDELEG delegation on the same
inode. The new delegation was not recalled, so the operation can keep
waiting for it.

When a breaking delegation is removed, record its inode in the shared
bloom filters before clearing the pending break. Check the filters
before adding a new delegation, nfsd's included, so a recall on either
side blocks the other. Both operations hold the inode's flc_lock, so the
new grant cannot slip between removal and lookup.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 3435f012195b..640117dad3ca 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1629,6 +1629,9 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 
 	if (error)
 		return error;
+	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
+	    lease_breaking(fl))
+		block_delegations(delegation_hash(file_inode(fl->c.flc_file)));
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2089,6 +2092,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 		goto out_setup;
 	}
 
+	if (is_deleg && delegation_blocked(inode))
+		goto out;
+
 	error = -EINVAL;
 	if (!leases_enable)
 		goto out;
-- 
2.43.0

