Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220854;
	b=VhmiZaV+WLp4WqXRvd9UwsCIJWpzuiZrexMCJiLaM7ASanYSUGHNLO4yP/BOEqYcZ8cZ
	 /vJ55JnrtBcI+nuLsXbW6TqrWPwJETzxOpqf1f67SpsJ9hyflS1TU/tlF9tOqvfM+EYbo
	 yon4WybWtFl1JKFEL0f8xMYSv4op8TAR3wt2wLczOijPp8fczDGkQ9P/8VAP+1GT7uTua
	 cnVdRozho78vGBHahTHLJ4OU1TW2XBWUkTkTSfIKr23S2pzRXMERgCU+2YidwQv4hMvt1
	 tQYCjuWMx0Y9afHLsVPqxl5ndIypivWPXLxAaIkTLCPHIGCmN5X9RlEmaEEIWJg+yvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VQvrW4ZWwALWvrGnsO2mSVUkimDtu3xoCUHwyQvqIpU=;
	b=iIqhMQsS6Vj1mgP4KET6BoOQ+lhK7kfG6r5C/AxCjDDQhzuRXk5Q05bGV+Fw3l4z0TIo
	 VlBMiaUCNtOkoGVCjlrgfKliDUYBvfW2GWJR09tIDZBQqs67GjhaTIN9ExCj5fYA96ziG
	 JrwHWJnrNfoCqvXRIXMQbz+NPIkBgLaD7PfzurOWQurdDlA/Jr3MJ264ofyA/GuOdM8wy
	 gzSMIMFEI/7r60d0iuWPZ3wZJ/Um8dUDuiwHRWDGeQ6IVfZPS9SiauAUGASYwFvqHxhoJ
	 ZRj9bgNWkzfvAnaAbXEiVASv1QJZmTks0EwLzGE4GYKVx67nRb2yDVeqmEJRKrubL/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=APon2PwL;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94E7606A324
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A94E7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=APon2PwL
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so2306566f8f.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220852; x=1798825652; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQvrW4ZWwALWvrGnsO2mSVUkimDtu3xoCUHwyQvqIpU=;
        b=APon2PwLVJbT6Rx2BYHfBArK1pc+gMjqfufdvbpPaPFYkjUNauYwcmUfr9WY09g1kE
         0etBlH8dFXnaG6vDXNgB6msZ1gxkKgQZPiwJ6R44I++7wTKyAL21aV7pFbV27wTpzG9w
         4HmXbN558gHKIJC1+OpTuGhi+IiFdC/CccYARRkIFPQuwqmf792yXuJouC4C/iTHpUkK
         aOs8BntdPes7kP8nGosAxythZR/WW28LPH+pNTZyA3/NzaNvWy+i/IYOppW2G1xQy33Y
         /WOjWL/qspeMHPs4CIDWEwfCD0Fgw7rOiqZTCUh2o+H94YPfawGagM2J//cwdRfHqTvy
         rZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220852; x=1798825652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VQvrW4ZWwALWvrGnsO2mSVUkimDtu3xoCUHwyQvqIpU=;
        b=TtsW8iznmcEAsWoaAJyc3y3DdYwkycEiHpKNwPAcXdracjQsh/HbaLXGPtO1f4emmW
         qwM+ldc1apvHzreChD2U9n2IMlpJOpTFO0vBIETRCP0DKuW3tc8ViAOi5ajIGx0IPlxr
         M5FEP1pzwrQuGd4FnbwBSVagtct6xEtPN+2Zrll0P6aLifX74OlfdrXQM3JByoO/6R3e
         Zhu5FzRdew4Zq6/vYENI3kDbKpRBOS6SApTBJMPGEX5bCvTYo41brooGG76vDLEAiF+5
         oZ2bwiHXg3JgS+91XaeCjVKoSXYHwN/egDMEJAkg3NdsVBjrRD3cEzDVNjIWnC+AXl9k
         wbew==
X-Forwarded-Encrypted: i=1; AL+hErHrdvOaHFd0BiC9zxDft27hFZdrKuuOaKfcO+zgo1q2r1KaXte8VAqxKgAqCqta2N5UsCF8E7+lyBdeSJqZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEUZUrb1Dk3jCk0agOzMK8ICLY5cBCfoFis2hLwwuJjorcHaPd/
	i0b8cfe5c5snqmt9eIiz7uFXZnrvXpOdbnHGEJA532voiZcE8LIVJJCeagS5NXKsisk=
X-Gm-Gg: AZFdTZexXxmWv4XCRo3nEQmTTejvj777hxNs8riGbUqqCDaFfdd/gXgm94iNeZZbRWr
	Fgim8zrHFYfKAGQJSOkXmOhykunT3VyBvh1aUCJTL96jTOubeKGZHhjOGjIS4T2UjNOQD6ArSg4
	3Nu+JxJwmbrQ/KBua1rBcDBCa3esVJ8cqMZPS8Y6nVNWpveXL+Fe77wI/YSZvOCm1aFsvYpP0N6
	Uu8mhMWujVQ0tiIs20cYnEpqhSSuWwcY/4vpBmeronm/hOhUT7zyJ/VG5M0ELLCrq0Qmd9OFmYC
	gxg1MTQ3lbpwnM3aWuaX1Q/BCDPjiTMdYWWMAGhVysnIXQXzUPmBYAx/8Wa0mSpNJ5VEnyefDo+
	vEOBL6j9JBzQnY1Lm4ECum51L35orittOqMdE1GxvdMBdOSZ/M2A34ux9ZT9QWxYbvaREixXUJi
	BuvP0bZfeflObs3R7ggQf9smQCHJG0Jq6yCRNz/mDD6cfdpExRoopbJM+Gn3PZW7PNbmBYe2KFi
	hBs0JWrwT81I9djgqgqbaGIlxpuqMDCe4WJfahQMum8f9Q3KJL7WsXNJXitmvdI0nI0Hf3yAhkC
	SjOrKePmk0T0eUedCrYuL/ePqZKtPaaZji/FjNj1wz4Bo0OHaDXuw/Fy9Jz3TI1iRWHNrbLL8K2
	/Ffe2rkbcsxMgMv8dNeb4kA==
X-Received: by 2002:a5d:64c8:0:b0:4f1:580e:4517 with SMTP id ffacd0b85a97d-4f1580e47f1mr4324171f8f.11.1798220852028;
        Fri, 25 Dec 2026 09:47:32 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm40277804f8f.58.2026.12.25.09.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:31 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:30 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 8/9] null_blk: report unwritten blocks with SEEK_DATA and
 SEEK_HOLE
Message-ID: <2dd87f69b375bd2027c6cf345e94a38ea97ce843.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

A memory-backed null_blk device reads unwritten and discarded blocks as
zeroes and keeps no memory for them, but lseek(SEEK_DATA/SEEK_HOLE)
cannot see that. Tests of SEEK_DATA users need a device whose holes the
test controls without a backing file.

Implement ->seek_hole_data() for memory-backed, non-zoned devices. A
block is data if a read would find its bit set in the data or the cache
store; SEEK_DATA skips absent pages with an XArray lookup. Bad blocks
are data, because reads of them fail. Zoned devices are left out: they
read 0xff past the write pointer. Without memory backing, reads do not
return zeroes, so those devices do not support the query.

The search holds the configfs mutex, because null_del_dev() frees the
device under it while a file descriptor may still be open, and drops
the data spinlock every 1024 blocks to check for fatal signals.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/block/null_blk/main.c | 117 +++++++++++++++++++++++++++++++++-
 1 file changed, 116 insertions(+), 1 deletion(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d439f29e5210..f16ba5702d0a 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1814,11 +1814,123 @@ static void null_config_discard(struct nullb *nullb, struct queue_limits *lim)
 	lim->max_hw_discard_sectors = UINT_MAX >> 9;
 }
 
+/* Find the first page at or after @idx in the stores that reads look up. */
+static bool null_next_page(struct nullb *nullb, unsigned long *idx)
+{
+	unsigned long data_idx = *idx, cache_idx = *idx;
+	unsigned long next = ULONG_MAX;
+	bool found = false;
+
+	if (xa_find(&nullb->dev->data, &data_idx, ULONG_MAX, XA_PRESENT)) {
+		next = data_idx;
+		found = true;
+	}
+	if (null_cache_active(nullb) &&
+	    xa_find(&nullb->dev->cache, &cache_idx, ULONG_MAX, XA_PRESENT)) {
+		next = min(next, cache_idx);
+		found = true;
+	}
+	*idx = next;
+	return found;
+}
+
+static bool null_sector_is_bad(struct nullb_device *dev, sector_t sector,
+			       sector_t nr_sectors, sector_t *first_bad,
+			       sector_t *bad_sectors)
+{
+	return dev->badblocks.shift != -1 &&
+	       badblocks_check(&dev->badblocks, sector, nr_sectors,
+			       first_bad, bad_sectors);
+}
+
+/* True if @*sector starts the wanted data or hole, else advance @*sector. */
+static bool null_seek_step(struct nullb *nullb, sector_t *sector,
+			   sector_t unit, sector_t end, int whence)
+{
+	bool cache = null_cache_active(nullb);
+	sector_t first_bad, bad_sectors;
+	unsigned long idx;
+
+	/* As in copy_from_nullb(), the bit of a unit's first sector is its state. */
+	if (whence == SEEK_DATA) {
+		idx = *sector >> PAGE_SECTORS_SHIFT;
+		if (!null_next_page(nullb, &idx)) {
+			*sector = end;
+			return false;
+		}
+		if ((sector_t)idx << PAGE_SECTORS_SHIFT > *sector) {
+			*sector = (sector_t)idx << PAGE_SECTORS_SHIFT;
+			return false;
+		}
+		if (null_lookup_page(nullb, *sector, false, !cache))
+			return true;
+	} else if (!null_lookup_page(nullb, *sector, false, !cache)) {
+		/* A read of a bad block fails: data, not a hole. */
+		if (!null_sector_is_bad(nullb->dev, *sector, unit, &first_bad,
+					&bad_sectors))
+			return true;
+		*sector = round_up(first_bad + bad_sectors, unit);
+		return false;
+	}
+	*sector += unit;
+	return false;
+}
+
+static loff_t null_seek_hole_data(struct gendisk *disk, loff_t pos,
+				  int whence)
+{
+	struct nullb *nullb = disk->private_data;
+	sector_t sector, start, end, unit, first_bad, bad_sectors;
+	bool found = false;
+	loff_t ret;
+	int i;
+
+	/* null_del_dev() runs under lock and marks the disk dead first. */
+	mutex_lock(&lock);
+	if (test_bit(GD_DEAD, &disk->state)) {
+		ret = -ENXIO;
+		goto out;
+	}
+
+	unit = min_t(unsigned int, nullb->dev->blocksize, PAGE_SIZE) >>
+		SECTOR_SHIFT;
+	start = round_down(pos >> SECTOR_SHIFT, unit);
+	end = get_capacity(disk);
+	sector = start;
+	while (!found && sector < end) {
+		if (fatal_signal_pending(current)) {
+			ret = -EINTR;
+			goto out;
+		}
+		spin_lock_irq(&nullb->lock);
+		for (i = 0; i < 1024 && !found && sector < end; i++)
+			found = null_seek_step(nullb, &sector, unit, end, whence);
+		spin_unlock_irq(&nullb->lock);
+		cond_resched();
+	}
+
+	sector = min(sector, end);
+	if (whence == SEEK_DATA && sector > start &&
+	    null_sector_is_bad(nullb->dev, start, sector - start, &first_bad,
+			       &bad_sectors))
+		sector = max(first_bad, start);
+	ret = (loff_t)sector << SECTOR_SHIFT;
+out:
+	mutex_unlock(&lock);
+	return ret;
+}
+
 static const struct block_device_operations null_ops = {
 	.owner		= THIS_MODULE,
 	.report_zones	= null_report_zones,
 };
 
+/* Zoned devices read 0xff past the write pointer, so only non-zoned ones. */
+static const struct block_device_operations null_mem_ops = {
+	.owner		= THIS_MODULE,
+	.seek_hole_data	= null_seek_hole_data,
+};
+
 static int setup_queues(struct nullb *nullb)
 {
 	int nqueues = nr_cpu_ids;
@@ -2063,7 +2175,10 @@ static int null_add_dev(struct nullb_device *dev)
 	nullb->disk->major = null_major;
 	nullb->disk->first_minor = nullb->index;
 	nullb->disk->minors = 1;
-	nullb->disk->fops = &null_ops;
+	if (dev->memory_backed && !dev->zoned)
+		nullb->disk->fops = &null_mem_ops;
+	else
+		nullb->disk->fops = &null_ops;
 	nullb->disk->private_data = nullb;
 	strscpy(nullb->disk->disk_name, nullb->disk_name);
 
-- 
2.53.0

