Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867711;
	b=GrJ5mM6o8KjAIu5OYXn/iqFp7dCVG/dVx1HiLDUBlDAMlhrNz7UnEdSq4Wl8MatYPMJQ
	 iBCKOvVQItG8a/DcyeQkPxNqql/cbYaSf4m+nPHe1yVbTe+gZeMqEJSS/KkN9C232Enf4
	 SKv9RJ4CO4wDS+ytBoHRQr6oeOAY2p23Nijy45zae9plCrHd5klMy27xxv4+j4dSfsxuR
	 CD6Vb9yPUNf3H7MhjNy/Or9HK6ZnsYLtu0oJdi81f5Z0w0lVocU8pH8ZCHwmhFrI8+jXB
	 ZZSnL61lwXZ4+Umdg/ZNVs6R76r4SpYjBWkXnH1WWQ4L1kmqM+b4lHsx+pC9OTNqInw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=J0ZOVbwoA5fGvdKILo6QCYYxmWJTFOINJeZKvt4n7js=;
	b=H/4MRP3pKGz/Fjg19PEQ0Vcsa6YGVE7Jx38zbMRbgRo/eR+7Q7b6oQf9UUgocDe5nb1J
	 tz0IaBJWAE6IhheA+AtsB4hyFFBQX+GGHUUcI/Y14a+sztvHFW1GRYj5iMsysywjs2Qk2
	 B4jHMf/T0nYSZDb9ddghN2mA92cy7mx0CJL/unEyWK5P4LHsC/riTw+LW/TO4Exrvjbs5
	 b1Dm0EGNIcIoeDAU2/3lVIl+UpMON0SSfty4skdCLGO8p+l8HH7CSkULnVJ3gN+UlEzaB
	 b1TCgrRbfOL/HmQrV52sG5IDjkaKV+H8n8mX+xajBzhEQekFY7NN8GedxnZKGj0c2+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKJZDgXh;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB20606A683
	for <linux-fsdevel@vger.kernel.org>; Sat,  2 Jan 2027 05:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB20606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKJZDgXh
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5607935b21cso129013581cf.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 21:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798867710; x=1799472510; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J0ZOVbwoA5fGvdKILo6QCYYxmWJTFOINJeZKvt4n7js=;
        b=DKJZDgXht+Z6L3PjRB/KsROBsOJNr9Y5pUVzXeexKk9TGFjqvG2+kO2DBh+RI5O/7m
         oTLGKr9gL3+QfBPARo7mYvZ+AGGsOSI5ozX2GIEsdfac7eG7ccIW/Q2IY3Vn9b9UCdd2
         3zdnrf3omr9hEbX8whdGLO1F6GpMTeWedwN26FoMSydoSs/tJMvR5Jr/I41hDS8g9EM1
         FTyjDBmZ2t8iJ4N3e/V5wxBqOEZV1rqWpAYD5+zxhjsZlFp6uUcy2H80HB67XfPInlV3
         WmmVLVwl+HT2LU/5JoJenR9O/FD+jMQJQwA4zyd3xDggwfsX0BD1SQejkf8NN02UHSZB
         UIVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867710; x=1799472510;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J0ZOVbwoA5fGvdKILo6QCYYxmWJTFOINJeZKvt4n7js=;
        b=d/GGZqXXXMMLqHJHq720WPDkS1E85n+AYr6KtdJ2nGuAmM6yPMBWDDKL+GcIUaK7yI
         sW28teZD0kuZnZMcmsqI4FXG6G/SsHnQx1c7Km7zjwBtyyl6/GTX0x0O4zfn8t5GtID5
         3Hhe5H3mFo65mR+gJYLCluzqAwnjWDIie/K/L8buVmBJoJEy5s4+uNrRqEwFnJEL4gPl
         HvxYaoUpA+YtdldAzpfdV+T4hco2Lnw1Vg86DT3LjitGz6vaHefWAEb+sS4C6EO6kWXA
         4DK5hDahIgOcyk5Us9ebBsEiF+b6iuAjgAQdjBFTHKSA1oJNA8AuqX5Fmx3QhZEVSB5G
         BSQw==
X-Forwarded-Encrypted: i=1; AL+hErEHquZtEWbICcQV4TofNjpUmQmycqrYLo/HPtPDe7k1oh6ihY3Bt43PA7QWh7ipnlsBGbKIRyzjqzIoO71J@vger.kernel.org
X-Gm-Message-State: AB4q+uECLEhUv13rEAMHjNi6/zIWWwgbbzFRC72J3E4Ba6vMv8Ah8J+i
	IUvxDdLrvqsneVQkn9NkvPBIZOQfp57BgwNBJEdnQIXrmaXYrTIyEpJ3
X-Gm-Gg: AZFdTZftTewYqqrNzB/jG9kSqOrZPEoRwT/AFY9bRQum7ird8hrVCYQem5+mDGCbzsI
	M5lkYRurJldxVPpjWc1jHvs7uwg3wwGvE8ZMYOy7PptLcrdGidMwY2u2OdgH2lDWtNceVN67ld6
	72g78A1VH2g7Vvn6g7r1QiUmw+8ZN3zGnltS33oxIS4djs2y6OuCZwo3zoD/wPcAfqr0WV11/S8
	4TBVg+5XeV0BgSEJx+AIWm1IjnRnNGzvsf/Fsq/SHOw/RpT7BmcnKIqYATM9Pjvjqy4TOXiATxm
	bp1erVMmYhG4xjtUcH9n/JWzhI8tfmeT4dSrVXqAThMvf1R9bC22slvlEus7tm534+2flicXkKc
	U5BGVpLDEkiO03L3IunbwsL2Y1y2pbTIlfHxK9cT1aCHBTC0mK9L4OGV1uITUPLzI7YY8DLAtxz
	5WRi7GiGVrB5HTtfm2yX6b8jZ++DkHdBuJx1QZ0nodahaE3zuu7VIFbuEGvmHoTK/FkisNGMsLQ
	SpFiS0ylWQQobvLHWsq8JPxrnGHVD3uyqiBfbIfJcGCwVVm+AD6VdYo0/whcDLqP2f+0az1Xl7X
	dZ+XVK+4IYDSBmmyZ0yEb5xoWaZC5Z2CwY+kvlmAqvHiQrxvgJhdZ/kD0gW8cqrhI5ptisDbsFS
	SGbhLdf7+4Gh3uK9P9Sy1U1rgWnGX2m+e4FrbvunE7aiJmm/gPH31e03YGrwAz4n4
X-Received: by 2002:a05:622a:450:b0:55f:4ae0:e06d with SMTP id d75a77b69052e-5608f48d9b6mr595133691cf.53.1798867710332;
        Fri, 01 Jan 2027 21:28:30 -0800 (PST)
Received: from desktop.myastound.com (216-164-35-7.s7685.c3-0.snb-ubr1.chi-snb.il.cable.rcncustomer.com. [216.164.35.7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56092fcebf6sm251424851cf.11.2027.01.01.21.28.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:28:30 -0800 (PST)
From: Eddie Susalla <ejsusalla@gmail.com>
To: cem@kernel.org,
	brauner@kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 1/3] iomap: add a separate bioset for direct I/O ioends
Date: Sat,  2 Jan 2027 00:27:37 -0500
Message-ID: <20270102052739.343755-2-ejsusalla@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102052739.343755-1-ejsusalla@gmail.com>
References: <20270102052739.343755-1-ejsusalla@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A filesystem may have to make the completion of a buffered write wait
for direct I/O to the same file. That completion work holds on to the
bios of its ioends. If direct I/O allocates ioends from the same bioset,
it can end up waiting for a bio that is only freed after this direct I/O
has finished.

Add a separate bioset for the ioends of direct I/O. XFS will use it for
bounced reads on reflink filesystems.

AI tools assisted with the discovery, code, and testing.

Cc: stable@kernel.org
Signed-off-by: Eddie Susalla <ejsusalla@gmail.com>
---
 fs/iomap/ioend.c      | 12 +++++++++++-
 include/linux/iomap.h |  1 +
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/iomap/ioend.c b/fs/iomap/ioend.c
index 6620c33c952cd7232371579b89a92c61e1ce22e0..c383e631ca81031ff76773e371c613e7409a93a4 100644
--- a/fs/iomap/ioend.c
+++ b/fs/iomap/ioend.c
@@ -13,6 +13,9 @@
 
 struct bio_set iomap_ioend_bioset;
 EXPORT_SYMBOL_GPL(iomap_ioend_bioset);
+/* DIO must not wait for bios held by buffered write completion work. */
+struct bio_set iomap_dio_ioend_bioset;
+EXPORT_SYMBOL_GPL(iomap_dio_ioend_bioset);
 static struct bio_set iomap_ioend_split_bioset;
 
 struct iomap_ioend *iomap_init_ioend(struct inode *inode,
@@ -589,13 +592,20 @@ static int __init iomap_ioend_init(void)
 			   BIOSET_NEED_BVECS);
 	if (error)
 		return error;
-	error = bioset_init(&iomap_ioend_split_bioset, nr_mempool_entries,
+	error = bioset_init(&iomap_dio_ioend_bioset, nr_mempool_entries,
 			   offsetof(struct iomap_ioend, io_bio),
 			   BIOSET_NEED_BVECS);
 	if (error)
 		goto out_exit_ioend_bioset;
+	error = bioset_init(&iomap_ioend_split_bioset, nr_mempool_entries,
+			   offsetof(struct iomap_ioend, io_bio),
+			   BIOSET_NEED_BVECS);
+	if (error)
+		goto out_exit_dio_ioend_bioset;
 	return 0;
 
+out_exit_dio_ioend_bioset:
+	bioset_exit(&iomap_dio_ioend_bioset);
 out_exit_ioend_bioset:
 	bioset_exit(&iomap_ioend_bioset);
 	return error;
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 920714c149c80aea2291758b3fb79c3a1d8a8116..a11b20519a304c10e263b14424c1fd9ebba5baba 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -824,6 +824,7 @@ int iomap_swapfile_activate(struct swap_info_struct *sis,
 #endif /* CONFIG_SWAP */
 
 extern struct bio_set iomap_ioend_bioset;
+extern struct bio_set iomap_dio_ioend_bioset;
 
 #ifdef CONFIG_BLOCK
 int iomap_bio_read_folio_range(const struct iomap_iter *iter,

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
