Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590656;
	b=yGiivBjA+hOd7rfl41ht5fza+J84dWBHWFPjxOSqtWcsMxvoV/87fJzj0bYYMwrTDisw
	 JPMSyvia48wtuYixZ4HeCTaiX+5M8XSg024vqR+1ygYB7HF8Op58ohcExt8nC45mLmaBq
	 GPlxKvVuNp11QCr9XhevRNV2ZhlGeXZftwc4fE6zFx6PG8cGENS+WuZ7A+RmYf0DLMLgd
	 9iPCfwjY4HMg7uDfO1iUmFsgVowTB7AC86QOR/caILzAGSxbFkY7oiEXSbPMLjKfxNp5D
	 n2+/UQy6eL09JEsDMdKnQuKCR0PcV4QVMuSZVFZCxe/Bi4pfqVWH4A8lE6XBjCpg2MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
	b=gb3XnVOr66xNjGBTfSfLNdtgI78t55zfiFZpQ2/tKqSBI48s1xC7m4ORgZ3uD7t+sbWz
	 p2wBZ9KnNO7b1owZm3pEN670VbCbXH3XGtQspuHaZcmZy75fSvpXFL8Tzrg61WBrtF+dE
	 gYtNBaC6h95aWvOqqEFlNsr+wjDq45PAgrVvisfyqpBSCxaOWdQyTlq5HzIZuqJ0JdnSe
	 /BKHQIB0QCHdbtXy8DwwHswVHVKVaO8cEOTMRR+G8S6MMuaI3O/f34U7lJ1A0KkBoCH0B
	 49dYv/iDgGbuwXfVQOSfmLx85WuFAVmWIOdDRwAkRqr0AMB9odhGcqZjnC50KUSvKfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM0bTKZr;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497A960A263D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497A960A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM0bTKZr
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38752b8f3c5so677852eec.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590654; x=1798195454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
        b=JM0bTKZrSyweJdWXAhELFSiPlY1QTd6iZWSfYQ6hQi6XzLXJ3wF6FGgPWXVqZPb1eG
         nFWTvPB1YQn2wDUkjwHHZnSPOkvuuvZPytSVKJe4KHvp/hAHF6mzBqAzVWhhgE/pJnZ9
         vc1xF+hAkPNdSEkYWBA1tI8OOV1sl+bPsCgm53jSdXQWrkJnimCj8Pp3uxL+zA5QXikV
         9dFsz7YG+htAFkeA9nOQ2uo7GImakEGwtCK0AJv9/74TfD8sQYj5vGAbVIHh5DW8ypyf
         JirrMfN3upZudadJr72dvuCyVKSERZCuK4QVgOvJpeMmEo14Zj0kDNC+acuRda+PLxAH
         UwQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590654; x=1798195454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
        b=hy5ryMfZtXgIj77UmnBUYD6FS95ArJ7GPhIH/9RjpHYDTGuLgAEZjxanmOGXTRQy2G
         sUH5U8wRXQfuhy6xmafSEtNKCW7W5qlcgEaj6g5PFz+/faEDWjCC5c8tHBPWiDZZhv1u
         vYiqiS2BPsZN6r64vGMkA85CmgzmYuu50b0dDQBAWdYW8cQIIt5EsTueAHl7X4AzNDXF
         qtfWPHuU+d17dHMY4jSWNv9/JpFLCJg5Ixm/n1UUZSTgovy8dTy/Mzu8lddhWZD9Bnp2
         ixiuOcdPSh/JbZr04AXcYVCXJdyE42a06EbU8E2XaAhS1EcRwDYcLvc9W2EfDccAMnkb
         7Jmw==
X-Forwarded-Encrypted: i=1; AL+hErFLIW6jnaMCr2HjJLzMCkEexJq/W8RtVh8bmHK6MMjAQ3Wl1I8pG0lcUWIrrnpRbiv31L9SSHyYsvnC+UGc@vger.kernel.org
X-Gm-Message-State: AB4q+uFVVKKGcDPc8VpA4LuaUEV6LqXhTPssWQLEwAFtXNAn/vabgWvg
	BfY3pc4+I7V7J9PpCnKSmcU7DwsG3fdtEXz30F4jT8T8TrMijeYJRPMo
X-Gm-Gg: AZFdTZf6gSKl/KwhuxfOXEVbOJ2XEZ/48fNHfxmoFxNtmSSBuFP+iKWordlsMHEYpef
	wFsM2MMmHvxpg7lj1JiZGUUooALCnNRoUdyNwWCh1v7uFA8XPSA75lHuWoNX/+eLNIH1xKx+fzO
	IHibC5B4uk6OiqsCvjk1/I+V4GbpDsKclav0G/si2m3oISPWxd4ZKoRquFsDEvUlfL4D83JFhKQ
	/lP0Tao0C++6rZIagNbwvd/GsukTY18HmYIdjIrn7z0kEFRoqZPQcbOnXLoxQOXfEUek6Ew1m/n
	xsI24kJPc3GaDXv6tWVAZEjCwhDfRChcF4ETOjz5UVAwSwGn4t8tR72gERO0m6OwKKoPLcPgavb
	26PoFz28s03q/z0gRlOO/+NtccrGwVEVTuzX+yZC547gG9V8BuyOMk0li+qDEyZImniK85uQbpY
	DoT7wFo1YidBGUi5DSOtggi8ruAFYF7eLLcSw9K9ujQ4SVPQPIdWpOspEx7/Qkm1PGuqwC/57kZ
	LCe/d5jn90ZkH57kF9A37eggMWacvZHMqUMhBuL2BJkk1YTyGYlHSrT1plUDr5nv5B12Xr1sqrv
	NprCJ0ircZ3Q+WHA6Uf5ClzR5AQn+ER3oG+wCOOwT5xKNCtcfrXu/LXvkCTbma5aje/TkbnDtDA
	9l29WLs2anjbmHre0JbJZF8oAnxEKubpjUIKttMapwApVbEuy4k0lSEz7J+s=
X-Received: by 2002:a05:7301:9f0a:b0:387:7d6:a91e with SMTP id 5a478bee46e88-38a72585252mr6448074eec.6.1797590654464;
        Fri, 18 Dec 2026 02:44:14 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:14 -0800 (PST)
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
Subject: [PATCH v7 09/10] filelock: enlarge the shared delegation bloom filters
Date: Fri, 18 Dec 2026 10:43:54 +0000
Message-ID: <20261218104355.47010-10-dennylin0707@gmail.com>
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

The filters now receive recalls from F_SETDELEG as well as nfsd. With
256 bits per filter, unrelated inodes can be refused after a modest
number of recalls.

Grow each filter to 1024 bits and use three 10-bit slices of the 32-bit
hash as indices. This raises the two filters' combined size from
64 to 256 bytes without increasing the number of bit probes per lookup.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 87dcb4673d73..671ee93b2d5b 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1500,8 +1500,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * unless both are empty of course.  This results in delegations for a
  * given filehandle being blocked for between 30 and 60 seconds.
  *
- * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
- * low 3 bytes as hash-table indices.
+ * Each filter is 1024 bits.  We hash the filehandle to 32bit and use the
+ * low 30 bits, 10 at a time, as hash-table indices.
  *
  * 'blocked_delegations_lock', which is always taken in block_delegations(),
  * is used to manage concurrent access.  Testing does not need the lock
@@ -1512,7 +1512,7 @@ static struct bloom_pair {
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
+	DECLARE_BITMAP(set[2], 1024);
 } blocked_delegations;
 
 static void age_blocked_delegations(struct bloom_pair *bd)
@@ -1575,14 +1575,14 @@ static bool delegation_hash_blocked(u32 hash)
 		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
-	if (test_bit(hash&255, bd->set[0]) &&
-	    test_bit((hash>>8)&255, bd->set[0]) &&
-	    test_bit((hash>>16)&255, bd->set[0]))
+	if (test_bit(hash & 1023, bd->set[0]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[0]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[0]))
 		return true;
 
-	if (test_bit(hash&255, bd->set[1]) &&
-	    test_bit((hash>>8)&255, bd->set[1]) &&
-	    test_bit((hash>>16)&255, bd->set[1]))
+	if (test_bit(hash & 1023, bd->set[1]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[1]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[1]))
 		return true;
 
 	return false;
@@ -1621,9 +1621,9 @@ void block_delegations(u32 hash)
 
 	spin_lock(&blocked_delegations_lock);
 	age_blocked_delegations(bd);
-	__set_bit(hash&255, bd->set[bd->new]);
-	__set_bit((hash>>8)&255, bd->set[bd->new]);
-	__set_bit((hash>>16)&255, bd->set[bd->new]);
+	__set_bit(hash & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 10) & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 20) & 1023, bd->set[bd->new]);
 	if (bd->entries == 0)
 		bd->swap_time = ktime_get_seconds();
 	bd->entries += 1;
-- 
2.43.0

