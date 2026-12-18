Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589441;
	b=avhBked0o9uEABX7rU3eHxKsML7dKrbhh+s6L6HrIlR5wCfDfPFwjKfTAvxG4CArSxN0
	 wVecbUY1TqjJrb3zku0ibsMLDujkUKuIOWmFo4lQmK0hDdfX8dgAXirBw3WC8O++seMK2
	 PzUuugltoVUm242k6IA3yfvBLsEB5sLLLWxHoNxaC/pw9ZmUh7Pz+pJvuVcXSRIGyS28I
	 W3wImqSakGQ1WF3aerV1tghTdmiX/Q9q/81GanIPZ5UcSkWLGgqESy6xqIc1cFUGqkF6c
	 +P7cXyTvpdB2QsjMS8SOYtreaKae0OlptnpsoMxE+4+beeTRJz9O6nW5lq9I+zxHTSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=afhFuJJObyg6OlhgJHlSjlbI9pLBVruWymzJJwdOdqU=;
	b=V9V9HersG/LJbXO0TsAZGG92/sACksg93JhCqnxtXyJQfNRUH5y38hjGisTLUEwgSYXY
	 WluVZudBLuMNGKhi51rNue6rx40lbcxxBb+WRe9BUJCJqDcAvzs978qV56DEdETSUWtAm
	 ihu9fyTVZfqv7g2K0RnvAXPMyvr4Pm5Z4bRQqXIVfFZSUqLVm7Je+e6kvxWX8r9Rs7r0n
	 vbtY3A/ql8jJkyV1qrWXarM0cl3UP7IEv3BuNzrjVNX5JdT2CJsHFrNxaaR2N8G9+EtqZ
	 B66sdjF7ZBkhBztmt23+DEp+eSMkI4RiUW8ilS0siK6qPsqBAslfXioGoYpafm12U8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kp4d9jtS;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99556606A33A
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99556606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kp4d9jtS
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f5298ef30cso16140375ad.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797589440; x=1798194240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afhFuJJObyg6OlhgJHlSjlbI9pLBVruWymzJJwdOdqU=;
        b=kp4d9jtS9CpBPHgjwCoVKbwpFMuSoOgQ7DLfM6T4D7kHnnQFm5R0KKCdpphzmWji0H
         BQSjpjP7hOCIRp3hL1tcm3h/SM2A6pAwIUPpS4oAx3tlIxa7sKRG0Ek83H9ZajFuVv+O
         KvloVkKUwfg6c+Eq89oK2H6R3XEeJcNszBb9n8BDQwcF17Fik4KRPIT3zMYopFz2Fnxi
         14tn6QVeWph+YQp/oUDEifQvwW3cYbN4OcL8iV5nWXDlzVU9jbwOr9vvKlsiODQEsxsz
         RwT2505EuGp/r7N2IXX77JZQE+vQxMayuTHtrxSVPVwzldGUQlEYxzEJjfx27bOlDwgc
         K+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589440; x=1798194240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afhFuJJObyg6OlhgJHlSjlbI9pLBVruWymzJJwdOdqU=;
        b=h5VHr0Yu9yxdwVgDl78UPSx5jO8IZOdwDcpM2wWrCgr6LrLZXn3uarKe0MroQAkkTZ
         3ybFVcMrMm7+ZK2bKsGck85YNcV6UPUm4cWgcrzbm1jEAKfZjqj90rbCqv4QtURQ23aA
         8BRUBM5VJqQ4keLDLS/2s6whUNz5yXJzWEtxUrlTQeKJwaChePh6kCxT84MAYX11ACoW
         Or468ShNOY2Mlbv2sIzBGbu+E/9Z5+QU8n5G17HJdCTpFTMqo1qES+Rk8NMongZOJvbl
         PgLzGu+S3tRnsItrcWcOA1A96ATYHTgtGIgCVnmEl4TbC/SXaXCZEd3GyA9ZQ+WxY52o
         +Rsg==
X-Forwarded-Encrypted: i=1; AL+hErHSecJcNkxc124+UPlOFNSoo9g4Uzs9kdTLIqYYJo3ZmKjGU8ZDKuNUAiWcaMqEYMRzRAAVLNr03LfWNChI@vger.kernel.org
X-Gm-Message-State: AB4q+uHLsJUDVTipGsL1tnfyvTfi03BvyCkdnhZuvu8XcPXBpiJfB+1i
	KWFmdyd31wnWHxb4BnvaYHC4zcyfs9F/yBcfzbDb9QLr7hfeVVP8xE3nB+jULJlAnwI=
X-Gm-Gg: AZFdTZfPJ+AT6PLg25zHQVw/xf5Smrct0ZInv9gcQseMpKjSDdyPAyFxm7CUjYjro1U
	UctVq6X/tRd1uIFPnWKjhroEUgxHQ7FvYeHgVwKFS1XdpsjEkSlH55LSBKJkXVMiz8QXzQe9lkh
	4LqMLPX/Bq2bRM0w/OcvvjqWKyyxW8amipbiYLUUmmgGT5USlBD3SEnDP5cbkbCWSjufJrITZmb
	WX+lN5+9VF6ebYipQEggXgKXBUKsQa0w8Ic048qviROIejsp9yM0sFdIPZ6E3M1pla+uNHo1ZmC
	Fn1gkLT0kMtP1+PcKLbScApAi3cAzzWJaN1jEdjd53RzdayBybgJG/QNtJ7DJDFLwm68QtgMKWh
	QTlRvb50mCF+bS09WWG0H3SIfGSb5MFD4c115lCPQAh+IVT59Mh8hOmvgUoBquoycHGfDIPOxJU
	B1UkYR+NeP92Q++lsNjdqgX4BcZ/uRVdzYg8IJz6aPB9vTJEaWLfNtQRWy3JiRTmw9H2KKKZBAD
	FavDOyARk6c3FgFMv1EPAas1AnN5GQa8TuaG/FyTUGqBBC3f+PofYs4w7Rv2zygq+aQklGOO7jV
	ZfYLa93fC8usAma8/Q4kLGK0VbfgGH6YfLBxuurp4gqPFGut1TEEainR
X-Received: by 2002:a17:902:dacb:b0:2f3:fe85:1a2 with SMTP id d9443c01a7336-2f548c7792emr46201435ad.23.1797589439959;
        Fri, 18 Dec 2026 02:23:59 -0800 (PST)
Received: from localhost ([116.132.239.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba0d91sm96085765ad.53.2026.12.18.02.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:23:59 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 0/3] ext4: clear dirty folios during writeback on shutdown
Date: Fri, 18 Dec 2026 18:23:50 +0800
Message-Id: <20261218102353.2641547-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

Following the recent discussion with Jan and Yi, this series clears
pre-existing dirty folios during writeback when the filesystem is in
EXT4_FLAGS_SHUTDOWN state, while keeping EXT4_FLAGS_EMERGENCY_RO
behavior unchanged so users can still read and back up dirty pagecache.

Patch 1 fixes a 32-bit signed/unsigned comparison bug in
iomap_writeback_range() where a negative error from ->writeback_range()
(such as -EIO on shutdown) spuriously triggers WARN_ON_ONCE() and
bypasses the ret < 0 return path.

Patch 2 discards dirty folios on forced shutdown in the legacy
buffer_head path (ext4_writepages()) so they become reclaimable.

Patch 3 handles the buffered_iomap path (ext4_iomap_writepages()) by
allowing shutdown writeback with dirty folios to run iomap_writepages(),
matching XFS's behavior.

Tested in KVM across default (delalloc and mapped overwrite),
buffered_iomap, data=journal, and errors=remount-ro mounts (verifying
that dirty folios are cleared and reclaimed on shutdown without memcg
OOM, while remaining pinned and readable under EXT4_FLAGS_EMERGENCY_RO).

Julian Sun (3):
  iomap: check ret < 0 before comparing with rlen in
    iomap_writeback_range()
  ext4: clear dirty folios in ext4_writepages() on shutdown
  ext4: clear dirty folios in ext4_iomap_writepages() on shutdown

 fs/ext4/inode.c        | 94 +++++++++++++++++++++++++++++++++++++++---
 fs/iomap/buffered-io.c |  4 +-
 2 files changed, 91 insertions(+), 7 deletions(-)

-- 
2.39.5

