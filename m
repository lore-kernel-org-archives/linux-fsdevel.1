Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433666;
	b=WIS2BjWblgRYgyBhU91j7wkTwTFEdghkTBK34Ncgmc1Tr3dMQVBFTMbPAdiifmF20zSI
	 eRS0tjos4wE8sn8WJPtcBO06oSA4R4pt2BP9kPktknRmmoEix8QlL09x6jxuSesQ2s4qp
	 BQuXlVKdRk4i/pIxAYJvcxU3wSLixhky01E5AjfGIiMBpPus8pZmIe2iFwuNm8CsxMycE
	 vD6PhpkVQolQWYEPWmKp1X3qogCHDbAHE97zj9EN/Pf2mb7+vryFGbOM+4iuWXPkbpuwa
	 Y5hiaQqaih6MghIl4/+sVV712zTocetLV6p3BIcue9lVM4cZiXXnJ6+y8py5bw4sWWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
	b=13rO3uRCkDm5gQ0nmYMZZ+jO6we9kVclnogIQ5GVesX/VzRLVJJgczvJBkcmyHyBP+TU
	 m1g+kh3jYuUtlDQARIQ6MtzsLUqQ0KoW3MGUCD/YNRaRKDLk0ypdP2CDqTLN1tx4qGskN
	 JVL4FCYn/d5QHZm45Jk3meyyPel58ml84znJCsDcikHGAlvcONAJ8oR49I3G2J2tDT7y0
	 iPBh1F2gPka04mMYw20Nh+8UXZ1HlG15OkxojuPcFh27zSJ6XI7U0OZxaMxAL89SbGmpF
	 bMmth29brsuGjNIFCC8XJoMUYQ0FtW/NU6x7IbEIg7Kb3JYYSXN5x/0ovsH0eNbUVqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mind26rj;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CCE606A684
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CCE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mind26rj
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so492799eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433665; x=1798038465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
        b=Mind26rj1KJba5727Gnda6A5PHPi6BNvANsfnH1jf91KBVXK3jWaNpxoLMvIfk7R+Q
         Hh+86Xo5rRhMs2XWB3D6GNMcVouUBE+Q+OrozJG4Yv22cOgoO3hw+RNKLGUqKTOnQmXB
         oBEPos9UMorLMhy+XtMKZKlrC8K5GAf5X2yZ/rkS5+EAY+h2iQiZOiBolBoD2BK2Lc1G
         Hriu6lqqUhqbeKH35EnbUgSpSydJa+0O43ZCsuTiWRhLv7dPBADwFPf/Jh8Il/EnNR03
         RIRk7iFuyDk4BW6dgeYaMAWe/R/AAxLWypCTlXMVy04OzStqNghK+fH/ATntewkDJ7aD
         6MEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433665; x=1798038465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
        b=XqoDQHJJi9G4PnyDG/eZP+oAwxcBcl2PW+sj3P4Y5Qxq6GR6WiKI7pvE02Pzcg6OcB
         FtVFEZc4Th4lyLl3x4pUFzEdHHT/5bBr+7/BPtjYV6CVAYwQjQCXjQzKqkvirlFofWoG
         QQOdhY3CVWiVR1Sd/3Y8PdN7x36gMhtxA5MsqzXFzMkbLTRvQChfj2cWEeDremEwAObd
         qGxz8nKIf217gfRXh4gi5WJvKms1DNzyG8rq8XyACmIMy50xwn/04dNRzTDv6+egMlRg
         7k15/XwhBHbA+6tO9gOgPPUvDnnfve6xaWl6UsY1uDgPdkRa416W5Gz0qgM+qfBmYUtJ
         z+Qg==
X-Forwarded-Encrypted: i=1; AL+hErEQuzxNGgBePiO9q3QFznHEGLmxMP1GP0HIUOgGb1Dvo8BLXn5S6n7L0fLPXdwoboSLzZnfjvVQ+VHHcd3Q@vger.kernel.org
X-Gm-Message-State: AB4q+uFSE1GNJTZFAzqD2Bk1tTb64oEC5VjJPFzmJrBy7KzlMFxRf9YX
	Q8W6CilggQJ58FNnjAt0ksSwR+WIforsJN7O0Dh0gu2Lksllp5PKrsPx
X-Gm-Gg: AZFdTZcc8OYun6atZuT4M+Iy6QmQJg8GxE6vL5zzi6VRov1sZhWxzp3BUfXATkcRsop
	EDJVttB3iYKe6mXLEQ7VpEohdTHIxn0HeWW/Sv11/pujVu+jOMf/BxWcPr008MWrFXMVy8giyPp
	Pp+kS5pAPOrDvwKmpqFjR4CD+xWnsw3HWq3KUBS0W3OwCrxmEhH/QPngL12bEpS6mJa6nteUudh
	cde1J9z68pVJZCx56VQa+1ift/424F5i1Dv7B57tO0YKDXIqqHFUl1ygG7swtpWLQ5bKp/KwoHK
	8gPqn4g2lDQvOleyeMFdB6VGePw4q3FhG9teG82s7IirRwpUY2srHMDtCMlHOp3+vtf4Ota3dUa
	pQKvfQJmAYIi8aOrM28VrdPXqwwM83I+SooI6FU73NCTbsGJcxSVtq/BEQmA3iqcRbseDihVdLZ
	xB067FsgF5570otj4C3nqJrXQ3orS9CWJbWtJJZRT2bAiIGW/6kxSv5DMWgZe+Ds1KSj8HDur7w
	INpQ/ZiIrJVtimchG571WnpDZ1DpTHXwUSKBNAK4vdH0T9BL7hut1nZmpnWGvn4xZpuq3Ws6P9Q
	F7rqr8HkGfm0MwPF1padhz+9oK8/TaVgzpAgDWnLFxSvFJ6OSsPFwE8QkFEXYsyN20X0yJ79+Xe
	pD+xgEv5W8/Z+w1k1Wr6w7HwQ3jG56Wcu6ivzd/g+Ru6BarjF3G9XyXGveP8TqhgB579SeLmL7D
	+k2u8b
X-Received: by 2002:a05:7300:8b86:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38a5769f9b5mr3490038eec.20.1797433664714;
        Wed, 16 Dec 2026 07:07:44 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:44 -0800 (PST)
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
Subject: [PATCH v6 03/10] filelock: block new delegations after a recalled one is removed
Date: Wed, 16 Dec 2026 15:07:23 +0000
Message-ID: <20261216150730.96063-4-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

When a breaking delegation is removed, record its key in the shared
bloom filters before clearing the pending break. Check the filters
before adding a new delegation, nfsd's included, so a recall on either
side blocks the other. Both operations hold the inode's flc_lock, so the
new grant cannot slip between removal and lookup.

Computing the key may sleep, so generic_add_lease() computes it before
taking flc_lock and keeps it in a new file_lease field, fl_deleg_hash,
for when the delegation is removed.

After a recall, F_SETDELEG on the file now fails with -EAGAIN for 30 to
60 seconds, also for a holder that returned its delegation at once. As
in nfsd, an unrelated file can share a key, and a user who causes many
recalls can fill the filters, so that F_SETDELEG fails with -EAGAIN on
other files too until the entries age out. With leases disabled it
still fails with -EINVAL.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 10 ++++++++++
 include/linux/filelock.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 61f33e70c873..1ea8a3809004 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1640,6 +1640,9 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 
 	if (error)
 		return error;
+	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
+	    lease_breaking(fl))
+		block_delegations(fl->fl_deleg_hash);
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2055,6 +2058,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (is_deleg && !inode_trylock(inode))
 		return -EAGAIN;
 
+	if (is_deleg)
+		lease->fl_deleg_hash = delegation_hash(inode);
+
 	percpu_down_read(&file_rwsem);
 	spin_lock(&ctx->flc_lock);
 	time_out_leases(inode, &dispose);
@@ -2104,6 +2110,10 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (!leases_enable)
 		goto out;
 
+	error = -EAGAIN;
+	if (is_deleg && delegation_blocked(lease->fl_deleg_hash))
+		goto out;
+
 	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
 	/*
 	 * The check in break_lease() is lockless. It's possible for another
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 4131599a14cb..ed07ede323df 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -150,6 +150,7 @@ struct file_lease {
 	/* for lease breaks: */
 	unsigned long fl_break_time;
 	unsigned long fl_downgrade_time;
+	u32 fl_deleg_hash;
 	const struct lease_manager_operations *fl_lmops; /* Callbacks for lease managers */
 } __randomize_layout;
 
-- 
2.43.0

