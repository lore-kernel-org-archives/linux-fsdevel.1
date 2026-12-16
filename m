Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433674;
	b=SmpAeoQMEvEJDLwcXSKguX9L1IODzgeNwbrcvqPMLoxycHY6ZBhD0VWlyi08KuCazc3D
	 7x4VA8ksttxDxxHCH5UWsMY2qDgDHzMur+LM2VHDuSWeI1WxvZvcN5MchIvjQbLe3DV1g
	 zShKu2VeXFd8bzqurcK6RPbYZF6lJO81r1fwJTQLx/6QaAQ35aWLawA/LldPZHmz/aOxM
	 5OdRH2RSCOaILsLlsDMbKJlusWdWMVHWX2Gqo3/Ntid+1GzRax171iDNbvJmDOaWdmauP
	 DGOFjuOJEf1KdzqbRUsEQCNt6nWl1n5JmTC3XPUTGDJHHZ/UIX+IDTICjRivZk/dm8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
	b=3pVOUCSp8fRIph3vSa+5cfD9rhv6TT4DWkBkZv0cVF+oCtLzuGV1gevy7Xu0/phUhZMi
	 XW0NzBCStPgBs+NGoeQQEYDzHN1YKiX9jLnPCn3EYEv3wyVTGh+TkO2zmaEmJOO6vDAi6
	 HUI7ckpd+7FBcxqrZRF3JM6n9yEjZuSSUO7yLcYGPnuEdXn5F5+F4Kb1UQIGPC+dzbvL1
	 q72ZdD499RMZmNhHTqxLnchrBUQNzbaKO91bF7FJKlZMbG8CBroDNktwN48ZSO3CMFyko
	 njGAqwMEme/J0SlWhvBIs4MGZ8NCO4cFK3YeEmrwdyorYnDo1FMC1C1iHhmMgfxGhAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+AvYgoo;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3568560A262D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3568560A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+AvYgoo
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so500156eec.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433672; x=1798038472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
        b=S+AvYgooSs7dKuL6emELhm5cEzlyWceo6g4w3TqsR99TXIMIHRFkGtnbvMe1hggmZJ
         UN+6ThRDPdb0yaA2u+RDFq4lke/OSc/ylDTpndrebSkgMQp3PeoTmjKc/CUkW2dqpy7e
         4WwY7qQid9IeULCF0EWXnlzo313KxaYw571EtukFh5wmd2FqKy/R/Ifw6f5vnfJkDYxr
         /to8mfT8mGb5ea/CQrnARTsIRhFFnmc+fGhrd4rlVrhD51jW9BhU0GqurAs8EMgYZGZe
         RT3mbU2GalKnvmVx70NlKmFd/o29Ip9JsHEwgZQ0SWkZcqZiL19kmxQFgEzj5T+50tbN
         Lb+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433672; x=1798038472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
        b=VQFDQ8hYV9zEgwU927p9/ddqSxIoY2wklsiZRWzst/GNvBaZdJu+e17AoNPoXhphEv
         7peNykOWoVxlWm6k22VqGgeu/sR+o+ZBkyJH7qLAvwfR7Vsjg74rI8FWu+2xgXpG6srX
         RvpWvc6946PVFQd6K0PWIpcuR+7k9NK+KG2Pt+QIzJ5exf/rh5CUv3FqFYBCxgbp+QtS
         U+hz1g2aN2x6Skm2fxOQD+gt+/dDQeJFgdd7DTEARlraR34bcJrEYtsVL85IxoH3UrI/
         G/UyMFQXLs+AvfESZ915/eZERoPJVcb3+VmZcGjRY56a17gH9Ckc8VJkjgkMDNE+ohb4
         vDvQ==
X-Forwarded-Encrypted: i=1; AL+hErEVKfgy9ot9Kw+hi0ZyrHSvApNZYCB40MecM6LU4GHeqdHkm7kajvYT9Z1omWiLmqJanBDi1VTUWi6mUO7P@vger.kernel.org
X-Gm-Message-State: AB4q+uGIo0GfpqMmApNNrU53zufpBQReZGGPHQJRsFrRDqrTarQyK+I0
	83AiI3H8pOdbJpE+pti0dYZGtJR1REJgWl0/pFfNteRhBK7eH4Qu0kma
X-Gm-Gg: AZFdTZfH39Ek21Ay2XDjfVp6jMNph2HvHLqA2ZL9CqvJfptsrORdedPFqQBGOCEGJCF
	4Gob/j/2JhKpGxAoUXslEPDoD+SYTwkdou7EDQL0183E+nLBKHN/Q0lcoaG/l+I/RX6nhqKMjYn
	J+114yxenCT/k7YNwzFLsH6uAqyaHxq/apHt7wT7oK9Pwc7kXzhI6/tbFroItc7/v3dNfJHBW5L
	V+G7QhumkzwU21CPeLYGgbnaHCt8IZNJJiU0W8peeqgW7FbNp7Fucz/hS2SEquziDC23xWQYSg4
	7n0G59kUtEP7POpR20IU+YUnECu81nPErCYEyCFu0CPBnMUqvHWTuvMnmnJVZeEG3BnBFbyyq4U
	IWU5WdozjzkYQVDUpOuclSbRcKMq8Poc6V5U0Kyxt1C6CRC5P02hBA7F/Sw/tRsRoZ1dN/JDai0
	GW2wygJnvnXLwMLSuMJqIRLOcLWhEPb9EzCeONY56uDsS7LlWR8JzsJshpHiMDiMnE/5twnRO7S
	CgtsGeJq+78Z5GRZ7WMzMXmQZ3OL22/5XHGbzunFyE46tp5KeoGoI/tB8X3p61DlRYpbSrqWy+l
	pjozIwQHu00eMC3U8BO4BF0ByM8MP0hXVaYKG6iDVMotyFNp6qytCqICHp4Jq2fdalPV9KB7IRm
	K4/j8zEHa3yCfuR9GynD4fDkx5r976UCHwmX26+FDMdZINLT8WlBgraIkpAo=
X-Received: by 2002:a05:7300:f68d:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a542fd011mr4015249eec.24.1797433672254;
        Wed, 16 Dec 2026 07:07:52 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:51 -0800 (PST)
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
Subject: [PATCH v6 09/10] filelock: enlarge the shared delegation bloom filters
Date: Wed, 16 Dec 2026 15:07:29 +0000
Message-ID: <20261216150730.96063-10-dennylin0707@gmail.com>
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
index 1e7795a430d4..16c387fc9adc 100644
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

