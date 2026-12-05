Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476299;
	b=ZUaM5z/vS7XJjUPyDjpdTHF7vxKp+91HPcG2GlS8yXEVGr52p8q3jMgzBT1wJdO/tB4e
	 vRhnlFYUzl6rxT379VJwskDXGWpHke/1OhurAv91hrOCWIsv1YvoyDqHZ2Aoo1LetPj1m
	 Z/Qcb2kesO9sA9A19pXG9pQ9ZkBzLsti+tLFG+bEAsGGnfvZ7DvOSSOJo4qXX9H7ECNvx
	 kBnR1i8JlNB0HPqJCHLKWlxSJWmBc5PflqWQyAWbAMH2wessPT2AQ/kKaMIMYskJ6x8yb
	 8tHLrP9e0DDGo0GZOBNLy+AvdpeM7BmmTtPUPEFvD3XxdJjrh3DwV3TC2iiQ80YxKBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476299;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=aIRus1Eat+hxd7GiThI/Id13Et2pPvhgr+W6fl2NxKc=;
	b=ZPGcPYxE8MX/+r4rqzKpFN3AWM/zl1O9wKazlv9PprmaXr2zl5rBXqduvCR1116tLwTr
	 mpBO3hNkgczinhvT1UYmPqr2Rj79R1CVvK8QENTgm2o+hIxzCNznX24JspbsSAqgLCLe2
	 l8JPE0cFns+hliwRVfPQF9Ndu39VH8epk5BmH26wZQgattgqaKiLVVkz6mSkdQimymjYm
	 3bh0eTIyjeMYPyh7Bccg6eOja3jWkh7H5rqiVlqK0eFWKs7lYQN1P+5ufupXPPijFOy+g
	 4sy0mwbE5jNzqZhAlZIx7mWVtI3RREAdGoZ8AIV7tCHZr563MmXQEIBcrv+3QA9zvhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkfqTpVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D047606A33A;
	Sat,  5 Dec 2026 13:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkfqTpVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883FD1F00A07;
	Sat,  5 Dec 2026 13:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476299;
	bh=aIRus1Eat+hxd7GiThI/Id13Et2pPvhgr+W6fl2NxKc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=hkfqTpVEZARZ/4vbvO8+5i7guGNp2xqnU0vt8Zxd5Vk/155KtuKBNqQSs3ba+qJDX
	 Sc/7JDucWrIQkrHjkC0hr7HzNxYtVJ+H4aCgijYdHjPcp//fHcT1X6ZK8rwtdWMYJG
	 mh9KmctaUqeeklf1TuyJX6UT5wiJ8Gv1XCsjQTGta7LnpTktovF0U34ArBIaXKf66Q
	 rQXHhMw7+FbhlIQzLFRnRpwnS4zZM5EeDJD+jWUmxLNvt4xzmSXEoExqrqfFsj3Qk3
	 llbT4+yh8AFIBCh9qbmcRrFhX2saBwWkrbYIHO06/iy6pBKbjvqEiE0a0DHU5DAZpv
	 ha70j5INBh8SA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 17313780043;
	Sat,  5 Dec 2026 08:11:38 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:11:38 -0500
X-ME-Sender: <xms:iQ0Ua96bzWzAPO-2ZGd1OVaoF8_Kgs6dGo-FhlR5xZk3t5MzvOiKlQ>
    <xme:iQ0Ua1ulyx1c6yzrch6RRQ7LmF25MHy4bwRV7-eSksLUN6Ngd7H1BT1EyQRTllF13
    yZ6CjlYkxBuGb60r0VPsHimO_2hDgvlmbm3b_0ADa81lEklpv1ht260>
X-ME-Proxy-Cause: dmFkZTENVPwwf7rNSrXtgy5yRvDna6LlDgPF3dJue4FF0+ZLLsZMQUOli4AqvUbOpddLyh
    iFYvN4nXm0a7RF592hOJk9ElQow3e0qKb0PX9uocLZZ1/IW9EvJt89l+a8bwdbCFN082vS
    5ssdjYL7gUe5xn31aBEv6vf+XqhiPk/2orbbocpl6WAGdP3X3v5JQKO+ax/6lSDMx9/qZj
    yh67E6y5pz3yXw+ozY6hMupjkcQrEXmdoomlKaxR4+7y6WQ+sMTHpMsqEizEIVqOELrnzj
    PEOdticmcSMyyOZp8N1/ZfWCnI5T80qWubSwOI0yQBwqLFawhffVOVUo7STf30L8dT3XVf
    cUMRP6lkJLFyq/VvqDyz2drYoxePPHhRfnIA0ew2MAB3ndIONA5QjVWwBQvwcg+EV57fWN
    6toRbTIQ2kIbmu9WEBu3FOKjMLiol9baWpPjRwwmieLqfFTBBi1c1aWEi66CwNP646pJg/
    FPgsLZaP++voUajvkTgMBMF6+qyu3bKSR/pVDpBWxuGkgEa2ZqF8mQ8HUzQDs3dIa7m96m
    d3vXjCe8nll+PboI2e4h9Cv4ozwqpsCGPmYYZZlfhaevtkYRIyj6Op6nI/Qq4DGxKg0ee5
    knHgeNWF9ruKb6tDKRUCwO3kxR4SF+tbLdXdQ/z3GyLUty8tOXeqOol4sNdA
X-ME-Proxy: <xmx:ig0Ua5cWBPBIXsAPTU5l1-0AFh4H_Yt5oZG8Ovd2-PkQbndMdTwDEQ>
    <xmx:ig0Ua8h9sG1rJxyfbQvF3QavTqQjhVuKqmiFmR-TFn0Y2GA1MKoMdw>
    <xmx:ig0Ua-k1VQaghq-HNH7n0VEG7M3bJru60JxISYlgI4xr4Ahq5QeSWg>
    <xmx:ig0Ua_gsEN-pYx4tTh8ZkTPMoiZ2TQavt0f-wm06yxlQJkjYtaV4ag>
    <xmx:ig0Ua782SwZTXwt1Y6jiX0KKJFy-1ae9GH-M9Eryko5FkKq937kjFSjq>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id D4D7BF60088; Sat,  5 Dec 2026 08:11:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:11:17 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-2-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [PATCH v2 1/8] tsacct: don't dereference a stale group_leader
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

bacct_add_tsk() hits a use-after-free if a group leader is freed during a
TASKSTATS_CMD_GET for one of its threads.

fill_stats_for_pid() only holds a reference on tsk, but bacct_add_tsk()
also dereferences tsk->group_leader, without RCU or a pid_alive() check:

    bacct_add_tsk(tsk)                  process exits
    ==================                  =============
    leader = tsk->group_leader
                                        release_task(tsk)
                                        release_task(leader)
                                          /* freed after a grace period */
    leader->start_time
      /* use-after-free */

The fix used here is to check pid_alive() under RCU before dereferencing
group_leader.

Fixes: 0e0af57e0e91 ("taskstats: version 12 with thread group and exe info")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/tsacct.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 48320684c7c01..d8e941674fb13 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
 
 	/* calculate task elapsed time in nsec */
 	now_ns = ktime_get_ns();
-	/* store whole group time first */
-	delta = now_ns - tsk->group_leader->start_time;
+	/* store whole group time first, or tsk's own if it's been released */
+	rcu_read_lock();
+	delta = now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_time;
+	rcu_read_unlock();
 	/* Convert to micro seconds */
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_tgetime = delta;

