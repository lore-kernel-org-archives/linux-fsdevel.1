Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322369;
	b=CrV8EEGXS11C9udVxnIDuUQ91fvXAev4ryn70sHRYW0VhDn+3pdP/7vozfqA0cRmmN2V
	 /jJzQVg6PGu9iG8fCfLyztvspqMB0Lq6yto+X54nlW8+H/P/naTJLoZbDv+pfbHEmIAQT
	 8cpbJNfMShzbFCp2N0c+OShQ+6OkVp90TgWmWRO/QPajV9fR8agFKgb03460PSTdj0/sq
	 51M3FlaC90fjYgDlzNna7KcV9ibZnHhauNZAZcS5TmDM+0n0dgKtkbBTHpiTOn9rW0VXr
	 FmgCfeQe3CKu8Z4Vi7bsZ9S7ntPaH5M4DIT5K778nrHapSjKGnOMPvK9s2knTQM4Ytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
	b=COQBI87WrOcvx2U97O+q6bq2hcOChvLZBGO0AoQrNM7oTy9nhsfhqrsAYXJLjoaC96MV
	 omsmwvxsmJZ4G45QalYWre1VftEqWFURUgk2S40ajIvI6KsSDlTyPC1yOcLAAxTLhOnOC
	 vhoNI754FSG+zH056n/u1j0Kfju2ZD25xO3y2HwHR0PkH3CrkDPDopJiRUU2SvJNrhhfp
	 O1XgZhDXS+Xw9JEGdCfhzgLbqsqLYqXU8vYF6kaQvejV3CEA7/DavP9KRls/V0p+VCFm4
	 /SQNg+D/u//IbuKqtdhw5dTzFq29tTBCpkLroqpeZ30jDe0PK7jawRXfEL9sdAuczsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2nMS0kH;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C008B606A69F
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C008B606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2nMS0kH
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so88159eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322368; x=1797927168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
        b=o2nMS0kHgeSJgzqdtax052dBvbcW/u2qu2VSEwC88gL+YGaOpoRpDsohF6CDrCWH/p
         adxfbcCUVKAMgu525g0k1KDJdTeTpImCgAOSIakq1/YaQQ88gkGoJ1qxr1+60fnmYzgY
         j/kL0jAJq7n6tyldZnmJ0I2lBb8dHiZKf3I7ANdREp8OMkyyAoUmvjjIz2vGulJZGIOW
         UfA+7d1k4C4MqzgLrWXQSsX7Q7ytKj3MC/pYONlyJh2hEtPQ2+S2fnj47xVQ99W1kcnD
         PAxtO+/OlxFJRmfYxdrERd3ETYZKycMPMrLmy7dyYYG64PpXLoRDXsp9Az9J89g5jTPZ
         4jMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322368; x=1797927168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
        b=Gd0eNsL5NCMYM8C9ABioaO6PwzPj8SljjztZHLjb93FA8jBlLdP3Jpd2qRqH66PTIp
         ncqy2p4VsCOx+lif20LBE4QIzH617m2uVZnjXfMPPIYmJNaWTK+JlmlVyL5oJxch90it
         AbnWe3djFSew7O4/qWA/+1uPj4603AOovVt3aiB4dc4Mf16h251JVzUj8U1JFjIUR+BF
         uQTarzpUhMqeaeXuxakAEQ/zI1NWZcu9R+9v7GlCwDCBUgqXZhW7hFhv9lCh8DAnfZip
         uyysojC+UrfziFhhmTnCXoepkYcE2N5r0DTZjouRQQbzTaQctcM11GnuYqUnZWoxknWD
         HAGw==
X-Forwarded-Encrypted: i=1; AL+hErEZnfL9EU4BeSvYlWvTrQRV1nF42gdVrhcwqUxc8rvAxx6YxO/BjjhVxPoY0jnsfgNRSEMG1te7yN3oZGdI@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ8uw9pjTQsibIUR4DryuKQbkt25WEsFJoj/bBSY1UFhWvjw/T
	4nBbj+KahJfsImCLzLW2TAcltbHg7NYTmqaqgDijUc8ZYLCWSw/8OPwX
X-Gm-Gg: AZFdTZcD58sEa42EZgQVWHJ1UuYjKkvzRhP6ZV4xH5ivok2cnetXcnfnY0p+NHtIfc4
	wxWQcJa11ejbCKWKALlSGj2JSc1z00LTvXwHwkfPEs9XARh0IHYgvZ2BJctYdvbd0AOoChh2naD
	zKrib3/0613dvpebj9fIhTf2X6FsJi4gym7aFInOeEYhAOpGspnmy9t9k5hKpJ4L5RwGV5z1UMt
	GqfK8yA+a96nJe6c9UjwlSGSYEDnhW1ybHw4IHzRm/Si+D0tc2ou6KzTIVwzZtXnW2Oao2DDWqQ
	J4AxPQTzI5JT1M9Tj7XB/e6Xiegf/0I3+DpX3fismEq+P0+b7yQHsjCPGHdcqOj2sayYi0Aav6f
	2QNbH6BaVZkBkiCzCbfaLyJBptnZ5sPrkVJFEWz0Wd2+cWgFRfEZ1ZdtuYzkEkXzDggu180OseD
	2wdXTQsQR5N9L5wPiB6KkoPwSPud0a/wO66c9g7Z4WDrGFgoSMpdxMBTYTFUbPx6kgsxPjI2vaa
	/S1yo4po6x5luWlG5HoYiDqa9hRwgyUjGAuJ3K9j9/r39vLUqQglKUcMapu5lJ7Jlzj5Ir1uOQX
	H8qfC/GnI3Cb+owWWXRCBbbSMZ2ZxTZkAu+bQ3UU/0BndItBxlduM0rJjyW8Gg63UYd9UvO95qo
	OqKwXgk72XFMec2a6haW/z/3Mq8ns/0FKsI0sXmf4ckmLPLGF2UUBZu3FdF9RJCZdDs4qWXcxNU
	PSvXcp
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389fc961ba1mr10401905eec.24.1797322367763;
        Tue, 15 Dec 2026 00:12:47 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:47 -0800 (PST)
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
Subject: [PATCH v5 2/9] filelock: age delegation bloom filters by elapsed time
Date: Tue, 15 Dec 2026 08:12:24 +0000
Message-ID: <20261215081231.96219-3-dennylin0707@gmail.com>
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

The filters inherited from nfsd are swapped only once on the next
lookup after a quiet period, and swap_time is reset to the current
time. If more than two 30-second periods have passed, entries can
remain set longer than intended.

Age the filters on both lookup and insertion. Swap the filters after
more than 30 seconds; after more than 60 seconds, clear both. Advance
swap_time by one period when swapping, so a delayed lookup does not
restart the interval.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 2030f1b5f994..3435f012195b 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1514,6 +1514,24 @@ static struct bloom_pair {
 	DECLARE_BITMAP(set[2], 256);
 } blocked_delegations;
 
+static void age_blocked_delegations(struct bloom_pair *bd)
+{
+	time64_t age = ktime_get_seconds() - bd->swap_time;
+
+	if (age > 60) {
+		bd->entries = 0;
+		bd->old_entries = 0;
+		memset(bd->set, 0, sizeof(bd->set));
+	} else if (age > 30) {
+		bd->entries -= bd->old_entries;
+		bd->old_entries = bd->entries;
+		bd->new = 1 - bd->new;
+		memset(bd->set[bd->new], 0,
+		       sizeof(bd->set[0]));
+		bd->swap_time += 30;
+	}
+}
+
 /**
  * delegation_hash - return the key of an inode in the delegation filters
  * @inode: inode to get the key of
@@ -1539,14 +1557,7 @@ static bool delegation_hash_blocked(u32 hash)
 		return false;
 	if (ktime_get_seconds() - bd->swap_time > 30) {
 		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
+		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
 	if (test_bit(hash&255, bd->set[0]) &&
@@ -1589,6 +1600,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

