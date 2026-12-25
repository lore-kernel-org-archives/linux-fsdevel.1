Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220840;
	b=YI9lf/++MS2VxmKGmnMgoRhsERM422Zwtzwx7pzWwNNv5H+wBqaRE0IbMt/pvW7jCTWC
	 KM+qJeyAFrbH98D7Om2Dbsl8O5cgmspr8fkm3FCdQGKCmbfglf6AHsIzcgunnrngRCacB
	 Ju0n520cKzqrQVdx2gd2zhzFE+rav0rfGgy24NJzAPgLWgZZJZ5/vSLJ9hYDv5cJ/mzdK
	 hZtLcTw8tMT8DFDPHeGH901fOtaad7R4bNjFSAPjHZYMgAhoqhMpX8R2MQeLsA0N3zlLh
	 EjuzPmLYzYqGvB6jAGMORP/7gn8pZWAMW/SFjv1p120+pt6XCeOoDRogRnt/fGkJ6Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
	b=twcuYzGoesHTFn1dQ+Vuu8XYsdfShJNXL/iThguWF1ec5N6wwyCwTmuYjQz07c6zASs1
	 UBHWNpCojVqI7weA/NYtx1eW829h2znFrlbAnXBZwKf12Rbcfo+/bWRG0YcE/fGPDTchr
	 Ic85bN1gXJy4QnqqHnNAEu4mZi+CXcH7MqzaHw7K+gQ3dxzXt0iO8XO6bG/Kgj6J1KJQM
	 rb4xhJKL5CedwGyD2b8zD9XgVt7NjGgD2DT294d3pvmWAaRlGIJP3B706FO6g8Mlg3vrZ
	 Xx2wOBAqflxS7t1VJqDeTif/BO9NRJaSNn+CZtloj850TgPy/tck0aRORcXp+z952tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=gAi6lyBm;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73DE606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73DE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=gAi6lyBm
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso25364165e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220838; x=1798825638; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
        b=gAi6lyBm7nQjHaURjH/TyfE3E98KlS3JjfT3VF3ypSH+tkArDVMeG5G6HUGjESBLA4
         6cUvQ9fcN/HuslwdG+0xViTEixceVmDvQfXJXJTHacD2/wAur/MaQ5/3XIHGzcMveOoe
         P4kKIdcqGAFbKKSNS7vpvxpEOiDyJUgvhmgDYe8jrYXUTG1NVBkLk+/VPXhbNzbWAwkU
         HdpX9xiyGkz/uXj8065719q5zaAMGTegY6hcMouNTCdWC/lhPODZ+vtr+m/Sv8aUQrWX
         A1TePT73yz5DEaJXMqotw7OpEJ3jpmt95GnvzRVXYPeyKLQQ1Scvrypoc4bhM/zf66rx
         OLHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220838; x=1798825638;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
        b=WY8zmXWEOR+VxVbFqDrS8qtmPrQIrnzvc/OmdKVLBWK5oCck5M06N5ZkLNlmdrBUui
         IH66uHzu23rJ0r0HgTFI37BbmcaDqUJQm+DfsVjRQlxW4NZzq0C0EUYjUZ6+YNiM0lsQ
         3FbJ9pzRkQritCfhcIM/MBO78NGhlH4GjRO51o+Valtdlzg++9TmE/utvvwDDaBceMps
         LzURXnh+QD7nu3hcraJlMHQ3WRPhJmY1wp3tGagWmqUkhDROwZtIEnkyU7/vBl7xp3hW
         BVLFUPVi/97UdOmdrOEdJHpicMNopFMZJ1yOcISXuE8Y5VDFcOYamdcXMzA0J0NOpyF1
         Bj3A==
X-Forwarded-Encrypted: i=1; AL+hErG3ex9J96rh69HB8oeprXlC7SHRxkj0KyzLv3QWwfEfzhHzqn5M/72f0eXn/wGWhTOh5JKZP+9cwNPws/0X@vger.kernel.org
X-Gm-Message-State: AB4q+uFep57NOiZcne0PgLzBM3RIBwDNT0HBRhO2XSAgqyl+5ZvNWPpW
	IDw3McEfrRK6LUxA2+VZJUd4bCCwBzENNvX3qnWeFA0ubmmBc7WdEXoibemfr7ltBoTlg/cn5BX
	+amas1bwuuek4
X-Gm-Gg: AZFdTZeq5VHPB+B+OhchpQdH2JbfrBv2ybPOr6E828sJ6xdJbj8Cbj++vsOLkf7/5Rn
	ZT6ZlRUoD4oZ54dfzGdhQr3LGho43ZZZyv0SiRVal66Hbfm74vUrxuEHyZ1fEqof69b+4FKGw66
	Nc1Av6wN6ebiUdsVdOZqSDPUIYZm7OEOH/CoXlGJrDXURMpNRr7HUwEL55yVSJra3xAi6kcFOk1
	gTmT1QIjl9EG0dr23l5WVrwls0A8phGBxBwByzdEKzPuN3IotWoXXfDsHqpqrnIEWomXjTLDPkY
	rgWy8jUDPoQJTWSQjnbXW1DXByucOF0WF37ba/+jedugwDPxVC9XuAjfmItVAkFdpwmkF8oJihv
	7aHqDkLIriBUfrFhi5rdI+yhtnJ60HXR5B/dE1rBVcFLe2+Kl0n16eZ3csEyzM7wjEj0xR2dWCB
	E0PLLFlKzcb65tDqdnPRbyz4tZd8MSC2zy1o4rrrlUwQ0gf2entBFhDUhKvRjwjaB3vCirOv1/q
	HvQSZVompWsks1H6uENBTRyKfbBbzFi5/svGUQ0+yO7XRl+p/IturjRfAcNIPr81UYBgW5hje7f
	jn8gwwb95h4uG7XKyMtvZJhGCScYVkDhk5tCcdNJNQ08/a09FxdALd9KyGDxqXCQJyVfahNpVI4
	IOXq3sdiM8bFGx4VsMrtC0g==
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr191816265e9.20.1798220838170;
        Fri, 25 Dec 2026 09:47:18 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm455484485e9.15.2026.12.25.09.47.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:17 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:16 +0100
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
Subject: [RFC PATCH 6/9] dm btree: add dm_btree_find_next_absent()
Message-ID: <c4f304160af5abde15e15b9fa3d76340da8c0e57.1798220518.git.lars.ellenberg@linbit.com>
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

dm-thin needs the first unmapped block at or after a given block to
answer SEEK_HOLE. With dm_btree_lookup_next() that takes one lookup per
mapped block, so a long mapped range costs one btree descent per block.

Add dm_btree_find_next_absent(). It descends to the leaf that holds the
start key and walks the run of consecutive keys from there, leaf by leaf.
An internal node's key is at most the lowest key of its child, so the
walk continues into the next child only if the run reaches that key. The
caller passes an end key, so it can bound the time it holds its lock.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/persistent-data/dm-btree.c | 70 +++++++++++++++++++++++++++
 drivers/md/persistent-data/dm-btree.h |  7 +++
 2 files changed, 77 insertions(+)

diff --git a/drivers/md/persistent-data/dm-btree.c b/drivers/md/persistent-data/dm-btree.c
index abfbbab8c7c6..e160707f4d26 100644
--- a/drivers/md/persistent-data/dm-btree.c
+++ b/drivers/md/persistent-data/dm-btree.c
@@ -498,6 +498,76 @@ int dm_btree_lookup_next(struct dm_btree_info *info, dm_block_t root,
 }
 EXPORT_SYMBOL_GPL(dm_btree_lookup_next);
 
+static int find_next_absent_single(struct dm_btree_info *info, dm_block_t root,
+				   uint64_t key, uint64_t end, uint64_t *rkey)
+{
+	struct dm_block *node;
+	struct btree_node *n;
+	uint32_t nr_entries;
+	int r, i;
+
+	r = bn_read_lock(info, root, &node);
+	if (r)
+		return r;
+
+	n = dm_block_data(node);
+	nr_entries = le32_to_cpu(n->header.nr_entries);
+	i = lower_bound(n, key);
+
+	if (le32_to_cpu(n->header.flags) & INTERNAL_NODE) {
+		/* keys[i] is at most the lowest key in child i */
+		for (i = max(i, 0); i < nr_entries; i++) {
+			r = find_next_absent_single(info, value64(n, i), key,
+						    end, &key);
+			if (r || key >= end || i + 1 == nr_entries ||
+			    key < le64_to_cpu(n->keys[i + 1]))
+				break;
+		}
+	} else if (i >= 0 && le64_to_cpu(n->keys[i]) == key) {
+		while (i + 1 < nr_entries &&
+		       le64_to_cpu(n->keys[i + 1]) == key + 1) {
+			i++;
+			key++;
+		}
+		key++;
+	}
+
+	*rkey = key;
+	dm_tm_unlock(info->tm, node);
+	return r;
+}
+
+int dm_btree_find_next_absent(struct dm_btree_info *info, dm_block_t root,
+			      uint64_t *keys, uint64_t end, uint64_t *rkey)
+{
+	unsigned int level;
+	int r = 0;
+	__le64 internal_value_le;
+	struct ro_spine spine;
+
+	init_ro_spine(&spine, info);
+	for (level = 0; level < info->levels - 1u; level++) {
+		r = btree_lookup_raw(&spine, root, keys[level],
+				     lower_bound, rkey,
+				     &internal_value_le, sizeof(uint64_t));
+		if (r == -ENODATA || (!r && *rkey != keys[level])) {
+			*rkey = keys[info->levels - 1];
+			r = 0;
+			goto out;
+		}
+		if (r)
+			goto out;
+
+		root = le64_to_cpu(internal_value_le);
+	}
+
+	r = find_next_absent_single(info, root, keys[level], end, rkey);
+out:
+	exit_ro_spine(&spine);
+	return r;
+}
+EXPORT_SYMBOL_GPL(dm_btree_find_next_absent);
+
 /*----------------------------------------------------------------*/
 
 /*
diff --git a/drivers/md/persistent-data/dm-btree.h b/drivers/md/persistent-data/dm-btree.h
index 1b92acd7823d..fe487edb194b 100644
--- a/drivers/md/persistent-data/dm-btree.h
+++ b/drivers/md/persistent-data/dm-btree.h
@@ -117,6 +117,13 @@ int dm_btree_lookup(struct dm_btree_info *info, dm_block_t root,
 int dm_btree_lookup_next(struct dm_btree_info *info, dm_block_t root,
 			 uint64_t *keys, uint64_t *rkey, void *value_le);
 
+/*
+ * Finds the first bottom level key >= the given one that is not in the
+ * btree.  Stops at @end, so *rkey may be @end even if that key is present.
+ */
+int dm_btree_find_next_absent(struct dm_btree_info *info, dm_block_t root,
+			      uint64_t *keys, uint64_t end, uint64_t *rkey);
+
 /*
  * Insertion (or overwrite an existing value).  O(ln(n))
  */
-- 
2.53.0

