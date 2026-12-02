Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171288;
	b=5mDsT9ZLqBzW1OezDI3QoFQFTd4Z0pJ874PElE91pWqqtVtVDPDkR7sdlphptWbbjoWj
	 NgFKAiD/5ujTVEfFhrnZwtG8CCfZh0GUOM2FzWAjgU3gk4inEB1yiWiFMSgFDtz7v0Yh1
	 weqksmHa6wBmci2MyS/jdxRsjBRrIti8+l33jqIi+u1ChVnJcATOLQG5WjeOhPjakpWdD
	 5na5z2f+lm08pBI88PRyHMrD7VXXkxUqHhFUv3VZzBZuoOkGsyKtdRvtlUBALLOYO2ND5
	 k7ibc9wktIfnQWxe3iTOoH/C1eOCajwbMGj3m+kRbfR1eIKvAsjID9F5IGU99ZX7YpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171288;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TvaOzU9uY9K6pVARHaGnIoRZymF3YvaskNUDZvpIPDc=;
	b=5K0V/LZz4cTmYN4a/IujKmInU8mPvB7tvX6Yp4YePoS2l11VDKz57tr3rQYrTSrb4XMW
	 EChsDvwDwbN9Thquiofa3y64BfcxdAI7i/XfH8TZqn9D184npBumohK3JcoatL2TTX18w
	 72qS2E8t5wqj0ASIR4MsHAFsot+Dnt2XABmvClmiV3bzTeNFFN06eHFliOeqn8eZmiBY3
	 ciWkqkNf0tGK1/2oOLoC+AbFAKVj06Fz8XynPT8HfB7SUIBHpD3Pycg2Ln4bLHeIs1PhA
	 CmfHDEUUHC3mObIQDcJhJfyCq+7Fu6ERaDqR3cN1WFlnR8JJio4Bg/cKJrQCzy681dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=N5jBa4+B;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4119606A338;
	Wed,  2 Dec 2026 00:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4119606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=N5jBa4+B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796171287;
	bh=TvaOzU9uY9K6pVARHaGnIoRZymF3YvaskNUDZvpIPDc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=N5jBa4+Bqcvls1jHQXE2m2/ZnO5Hx5ghGmNhnwX8r71vkj2EsywaclivPkd01CjnP
	 qxmBrXMte8s9Qj3xzsCZoYWR4HYdB00T0ZfKZewXVRmP/vxIdJr0OpolxNYgW+RZ8V
	 WWxeb9QiKKc4X/S8FX4GYjvLdQtkkHyXh8RXMWo0tU0KRxv3AWiqLHo8qw/eYMiPvy
	 GWJNsYcZKZosReWWgBJ5pYEYrtvR2MBkmRVvs0FLswWbFO5ib9TeFYrZPIaGXHZEO8
	 ad/aHQMYqjHIyR5PrEvjQxrgtbQONch+XNlesij4hgOmqL74r20X3W+VBfgF1T15dz
	 0WGXXPR7J1uHg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfJWV5X0kzYRC;
	Tue, 01 Dec 2026 19:28:06 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: tglx@kernel.org,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	shuah@kernel.org,
	kees@kernel.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	oleg@redhat.com,
	bestswngs@gmail.com,
	xmei5@asu.edu,
	xujiakai24@mails.ucas.ac.cn,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kmehltretter@gmail.com
Subject: [PATCH v2 04/13] sched/mmcid: Give no concurrency ID to user workers
Date: Tue,  1 Dec 2026 19:27:52 -0500
Message-ID: <a90ebc59893e6a994c5f93523e688e611960536a.1796169827.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
References: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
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

The workers of io_uring and vhost are PF_USER_WORKER tasks. They are
threads of the process they work for, created with CLONE_VM. They run
a kernel function until they exit. They never return to user space and
have no rseq area, so nothing reads their CID.

But sched_mm_cid_fork() makes them users of the CIDs, like every task
with an mm. The kernel aims to keep the CIDs below the smaller of two
counts: the users, and the CPUs they may run on. User space can then
keep compact per-CPU data indexed by CID. A worker adds to both counts.
In per task mode, it also keeps a CID which the threads of the process
cannot use.

An io_uring SQPOLL thread without a fixed CPU sets its affinity to all
online CPUs when it starts. set_cpus_allowed_ptr() does not limit this
to the cpuset of the process. The allowed CPUs of the mm only grow, so
they stay wide after the worker exits. The CIDs then spread over more
values than the process has CPUs. They stay below the number of
possible CPUs, so nothing breaks.

In testing, a process in a cpuset of two CPUs created an io_uring with
an SQPOLL thread. Its three threads then read mm_cid values up to 3.
The Sashiko AI review found this case.

Skip user workers in sched_mm_cid_fork(). Their mm_cid.active then
stays 0, so mm_update_cpus_allowed() ignores their affinity changes.
Kernel threads are already skipped, as they have no mm. With this
change, the three threads read mm_cid values of at most 1.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/sched/core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 575813b1ae97..cee702c981e5 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -11091,7 +11091,11 @@ static void sched_mm_cid_fork(struct task_struct *t)
 	struct mm_struct *mm = t->mm;
 	bool percpu;
 
-	if (!mm)
+	/*
+	 * A user worker (io_uring, vhost) never returns to user space and
+	 * has no rseq area. It needs no CID.
+	 */
+	if (!mm || (t->flags & PF_USER_WORKER))
 		return;
 
 	WARN_ON_ONCE(t->mm_cid.cid != MM_CID_UNSET);
-- 
2.47.3

