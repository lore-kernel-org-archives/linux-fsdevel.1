Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596611;
	b=mhyXxEVbQTm8EL1XmkCtxcyZOzFLyhsZ5ebfqlNVeGpLxTmQbXwYxRCJBweJNK5Hu6nn
	 2tc9Fg/3lqBSsKDSQ/73CBEBA+yjvM5cWeV+5jwAu1mlPTcf6iRs7jT5hYngdvnD9d1+s
	 3KJyzY13Ok7aySTE9foKeE9qDGwCNab7tzbgrmhG8sKzwlj8VF1asdB+wf/O889LlnJf5
	 25avrlgBxk2S4eD/nmhYwcQ26rd2U8J7yyvTreyWq2YUWQbX0ivau4HTA4Dehhpq6r4JI
	 PdJqEwzcpBBFXITBis+sXDazrnvF8pkbE8aTXVR/05F9Yk4GeweqkwWLND5RZ7aImvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596611;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1BiAtYOpLvgjTAA7+pj1k3hufIRo66tkt9dpTXl6psU=;
	b=boNw1zEWqWPHf1wzOgDEvcVaWcRWV+T5AqU9PM6s2MmcmVqNM0rZh48V3PAHIavBB6j8
	 MEdJpPvEIGvyyrIbpduPM+BL7f0Bvwt+KCjHs7HH8BFGJOwBVXYHMN9n+C47iquNO2xdv
	 6N4cDSppiuNaXyhbxoiuvUErVT2DbnuPVytqILBw9GFmjYh4V/JXTCutfp/mOiWuYEY6C
	 7cZ157qHwZtQJsqGeGyCJgyLrrJK152Ykhts30wLMFW1XcOhD9im0YZ5VW3iKx6duT/i6
	 T4Cczda/vWa4mliRxZrwUJaJ2IATk/Xdo93SerUTtHtDsrLWqbTd75L29oedtWTTFhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="QKuA/nQS";
	arc=none smtp.remote-ip=95.215.58.96
Received: from mta1.migadu.com (out-96.mta1.migadu.com [95.215.58.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45420606A338
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 12:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45420606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QKuA/nQS
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mBe3XWxyO2MIFqlM3lAY0obg7PQ+gZCClcf5E2EAs2Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797596609; v=1; x=1798201409;
 b=QKuA/nQSReJdpMNT5E9LQYE5NaBtg6J3stXRpoB5HR/NBfXfgGGQLQQcgKaOK4urD3FDr0oI
 +xeHDMe/JLZQYtVRDsnN+WRXYZ/Jf2YnXe/ftLNGy82Sx7YlT9VpYeQlVJvkpX/BXDOUZdyxm+T
 5CnYEhLSVLB4L6/dmQ/ZS1+A=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 22966f743c311463;
	Fri, 18 Dec 2026 12:23:29 +0000
X-Mizu-Trace-ID: 22966f743c311463
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Jan Kara <jack@suse.cz>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	rcu@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 0/2] Run the freeze_super() grace periods concurrently
Date: Fri, 18 Dec 2026 07:23:16 -0500
Message-ID: <20261218122316.402548-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <mvvgym557dieppoctjlmxrh2du352tqog7no6cez6x3k6k27w7@75vusskzzl6e>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev> <vrvwakcmvvxy5imxiwqirpziaqni73r4qvuyhlns4z3hhl3rle@sszu6txywvcq> <20261218013046.3141417-1-qiliang.yuan@linux.dev> <mvvgym557dieppoctjlmxrh2du352tqog7no6cez6x3k6k27w7@75vusskzzl6e>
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

On Fri 18-12-26 12:15:21, Jan Kara wrote:
> I understand but neither of these seem like operations you do every second
> or even every minute...
[...]
> OK, the numbers are nice but that assumes quiescent filesystem (once you
> have to do writeback and transaction commits, I presume that's going to
> dominate overall latency). But what I'm really after is: What is the real
> world motivation of this? Do you have some production workload where these
> gains would make a difference to you?

Yes.  Our cloud takes application-consistent disk snapshots and backups
of customer VMs through qemu-guest-agent, which freezes every mounted
filesystem in the guest in turn and thaws them once the snapshot is
taken.  Guest writers stall from the moment the first filesystem is
frozen until the thaw, so what matters is not how often this runs but
how long each stall lasts, and the freeze time adds up over all the
filesystems in the guest.  That is the "freeze 4 ext4 in turn" row
above, 105.5 ms down to 53.0 ms.

Writeback does not take the saving away.  The patches start the grace
periods of all three levels when the first level is taken, so the
second level's grace period elapses together with the first, and the
third level's elapses during sync_filesystem() instead of after it.
With dirty data the freeze still completes about two grace periods
earlier; only the relative gain is smaller.

Thanks,
Qiliang
