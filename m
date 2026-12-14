Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252058;
	b=K840vbglOvo5NcsLxbFgDd6iXXvsQ64NETGwbKw4Uv81nWGYXv437lR5SPtX3CZlkpkU
	 KWZ8Fbw06fGj79GX5qcumvCzU+MuRwWEhSuLO3PV7n0o+VAghwkAi0kZoXlobSGCT275w
	 qljfjF2Add0dvYXzXIcyH7pE6b+0yO1re6pUUtWvqyOjP8Jthau5Bz/pZCZ9lhdyn0y/z
	 eRSS5ebgTyYj+J0vEksedJ/ClrRx6qIHxGk3lmCpvSwGRMoocZCUx7yf5RU+PeGftWdxH
	 jLXakO59BhyxRTlRQlhaWmpYzb8wU5tXORg3FuNNtBQRJN5RGno12z+pVVE+jQ3v1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252058;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=eymXnJ1w+gzKZNgncPYncYQvH0cAGKKPySq+EWvv+Ak=;
	b=p+DQQXGh4KenDd+x3SVl1wky+WYy7le/xzFgh9reM4XOjP6LUfXzH+PK+rIfNoPiO0N7
	 j19wshdL+wnT9h+arpYeS3XAZ9bLA7IZB4NOy7IQqyRG7Res2jSCd9lp6BoluDzFXFqn/
	 dD1g130OBA1v2xmRIFWhZS205JKT05QfmlZBKBIv2fomSf1zyBkK+3cEpDCmy+Foy0L2R
	 sTsoAhxvF88TLPGfO/C0c3kKYg2Ra+sZiYaFRfZSja8jA2c+A8pGJhYr4W+NjNC2lCkI1
	 GgBkmpHUGZPc7Y/dExkj3xeS9HnQEt1rPpl2cKl6RfSZIPCA+qLJHJ2CSPVd3SJm27g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wbAnaoEb;
	arc=none smtp.remote-ip=95.215.58.33
Received: from mta1.migadu.com (out-33.mta1.migadu.com [95.215.58.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5988F606A327
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 12:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5988F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wbAnaoEb
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OxXbPCH/rLRK9LDwpFNndyo3xEYLXGYHkxoht/R8SpQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797252054; v=1; x=1797856854;
 b=wbAnaoEbOAzjS2eAz+CQmc4ScSfFwr9rs0Jvwfw+k342arScNFdsPKqrQiO8siK6rn3MjT/P
 Pui2RwN11XLlDb6+gcLLaETfGR07LOkeEPGPeuiRynqPbqNj4blolPHGbFgL56Tj6NWETr13oDK
 Fdl9uQY0xxW/vsuwtXKqN8kE=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 92211f785b37cf53;
	Mon, 14 Dec 2026 12:40:52 +0000
X-Mizu-Trace-ID: 92211f785b37cf53
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH 0/2] Run the freeze_super() grace periods concurrently
Date: Mon, 14 Dec 2026 07:40:42 -0500
Message-Id: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMrjH2sC/x3MQQ5AMBBG4avIrE3SNoq4ilgUf2s2SCsixN01l
 t/ivYcSoiBRVzwUcUqSbc3QZUHT4tYAljmbjDK1NrpiD3ewj8ANDjvXdrSTtgataihHe4SX6x/
 2w/t+l7LwA2AAAAA=
To: "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: rcu@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

freeze_super() waits for three RCU grace periods back to back, one for
each sb_writers level, and they make up most of the time it takes to
freeze an idle filesystem.

Patch 1 adds rcu_sync_enter_nowait() to start the grace period of an
rcu_sync without waiting for it. Patch 2 uses it to start the grace
periods of the page fault and internal levels when the freeze begins,
which halves the time to freeze an idle ext4 or xfs filesystem.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
Qiliang Yuan (2):
      rcu/sync: Add rcu_sync_enter_nowait()
      fs: overlap the grace periods of the freeze levels

 fs/super.c               | 17 +++++++++++++++++
 include/linux/rcu_sync.h |  1 +
 kernel/rcu/sync.c        | 20 ++++++++++++++++++++
 3 files changed, 38 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-freeze-gp-65b5c152e807

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

