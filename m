Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433667;
	b=WH4oEF46glFD64qghDlV3Cb/lJO28Hngd1G7ZsBtUr9CHzphmx+cLi52ThUTVXpex4VS
	 Yn/p+wEWG2+NWvNvzuqs3CaENngYl1sJRV5C3h4DfwJ6AIX32HNuiZdYPCAzF5o4t5IQU
	 XjzKwoYmai/qpFOtkT0Ar4xjLcNFrrq/iT5RpNRnu7nPH3uQ9jzpA4NRbLZfey5bxVB7K
	 B5Wj8R6mqRufbS8W4j88rUbUOfH+ZglZQIKKjEQqaFAXdtEndF0V9gh1zNXFwK8GvEZsY
	 h9dKdq7Q5h+GJCACrGIqjgXIVT6yTVSVz6Mt5A8FVac+U5BY/JfY/BQGF/5B1Cg6CVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
	b=E9w6yg7Aw2KVB+CIROy/r7jN1fbjy/rnw8/QlHJZ3rd+OEHMmWYMROmuyalUSEIL2Ie/
	 aYCpI3ncENThj26F/COQfdXiK4zVSV4C9TndAUxPIykpP43t/rrj5DQaEaUoohWG4+FUS
	 JDV2oz6vWFYlK6CesaY/rXwQ7R919VFUpDBo+b4uDF9cASEKlQl+X9Np1KO8JD4X86IvD
	 I3cC6VzZKazfRdrfgA2ROY+fzIhSU6aoB6fzw3TC8lCQk3tirvygOILdgkRhttBiTc14J
	 bppiwAI8EgA69eFsLstqj6G3BPfU3oxYNv4n8yrSu2PHaXLJ7n+YI6B65Mpz4HOWOxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwHwbICl;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6E260A2602
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC6E260A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwHwbICl
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so401973eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433666; x=1798038466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
        b=fwHwbIClyWBRig6J1yL0LTdQLMF5HWg1vSknC3wr6XsPQEDqUJ12tPUIcqibcj/Lo9
         Bup8g31khWWELalTY2Lght/iPj0F3jqlMLSxWgYY2owe/og/oQBrcAEOXZ+xbaoYK7R8
         0SDgxxR1KK9SYCzu+4glJopX8QNjFUlFkX+OAPbrexSozsx5ozM7P0+LQdxTLmgqEnxs
         tCAc0H79qt97bntktqphuu/0A+tpQkcbGwaxOgdQ6c+ZQnW7HU/ab5MBZHCIJYbmOOsb
         SnpM6L569TvU1VS+ld7hWnT06CTscX8JDKOCl7bjmdUKNLUwOGBYjQWuTW/57fNLCF2F
         rjdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433666; x=1798038466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
        b=A0EsX0LBOHEXv3tdf7qGisTtXIKm/XsCOf0l63MOk1wpdl5bSYKP6yFzNAU/svQdaa
         qF+4e/7Jd0aULIPdM4GmA5/bhYolM9qOphCG06Zt/NJV5e/kqaspaED3fRpyVQFIA4Us
         hzOh/3yaqr2fPcyJVawZazWBjSjUGX10zhS1ULlyM+hEc7LQizi4qhzhdJzUsiEH0OK3
         Kx5/l5gpzOLtQTcOZacgs3WpIrbhmU5pcCBpV7fTJr+y5d/FJz3ZezwOgwoZLxlhBySo
         5Dw2UtsaGStaEjdVXCgrEf0e6MAgRH/vMrFW0GK8udmBx6xQt1JA96g2uDUD3DxmJc5Y
         HzFg==
X-Forwarded-Encrypted: i=1; AL+hErFbC/p1ZwFXG6+l3C6rjuTXyj0FFaK2Zks/1T74Mr2yP/nUhovK6+s+o4mj5gA+0qLFRP09sFHagmKtUZbe@vger.kernel.org
X-Gm-Message-State: AB4q+uHLcxLVJCPkgWZYPhlHg+QO/1OnB+A4UXVXa54BOOv2viK1epi5
	cfsV1Vn945TIZ2b/Kq7JmfJWA33NKf//nG0IBD8SiXpXr4A4naUWrZ7q
X-Gm-Gg: AZFdTZdHKje0AYWSOsOWmIFh9njRwktMhRD6VwJaqsCWLb3uyWbX7EW1w0c0rOzUMpd
	2CkUA05kTYpmjzwJD/1oqho6+P8cqwnyEstJ6Nf181GDv99/aKzGKIxbOxa9Xm0RHFTvXJ+H05E
	B33ewieUnz9Q4revZpdN4CZ7ntGLTmB/iLVt0TQ8MeEUCAjoGuNiSDqRkVgyLFkBLWL/fKotWnj
	hj9709bhNl1i74fEZhL5UH7zTjD0H/Z/SfZ5Ft5WfXd7JBudkq5yP6dK1iWiSuKDxIDGNv2nRF7
	cOKEc1cP8NL6/Ea7Oq65YdRKnm0jJ9aiVw9yHDHZU6Pni2yocOxSWdfl/c6mtQgHnMj2S+GKU3J
	nncV7QPD/LEZfFSiNsYLsioL/LNcD7bVh9sTijiAyLnl8kx+IBTiARjQwUL/BuOSoLh3Hw1iTxv
	lfgm+gFgMMoczdVQSMf949iOukdIkUsbbrZaQlW5BaU3IJLevfUyNqM3vCnqnAVSrDjKzoUjV0X
	pVg9uGz9U6bZXTXWobfHAqEIVwUL0UJTVVS95vwEObTZeGfQmCF/7cBDImaRM8az6HYzFnChZhY
	fFKjwPdJN15RgroxhUuG5o1x2NVpiRRbDF4x2fR1QIgR+pSzCTS3b8sj136HP0Lc/PqCVhqE9YA
	0zRiODLo5T9PzDhqAPTC1IsES1c6/EaP15zaSQ7DvN2kSzvSQR6yjDwa0LHE=
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr4279570eec.11.1797433665966;
        Wed, 16 Dec 2026 07:07:45 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:45 -0800 (PST)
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
Subject: [PATCH v6 04/10] filelock: reject changes to delegations pending unlock
Date: Wed, 16 Dec 2026 15:07:24 +0000
Message-ID: <20261216150730.96063-5-dennylin0707@gmail.com>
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
index 1ea8a3809004..3f414a72a51f 100644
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

