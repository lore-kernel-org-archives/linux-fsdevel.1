Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912633;
	b=pVP0QbQLoIZilUwJW1xwR9KnA9wy68PUqbduttSrEVajF2HEsf4s2VpO45dJDtfCvJ7n
	 h/zdGKav+NFHAcsMHKGAD3p2CDlZJL/ahk/C7VqToz+zBtgkM6z/gNXjtaOUVa4udsFRf
	 uqo11S957M/B216evLxBucH4PFnaKoEEvModS2JtNOTyY3DT9+HxbYFhYnK2JKJynrMUV
	 XCzdEXVXL3RALZbR8/aKuG6BLdTzVAINFWPAOKHxHETVC3Tz4I58HXCwOsMMooM1d2P6a
	 IjQ6ZkaBTFLwa8z6DV2kguiZyZkixKTompnr6MOBmlt/RpHeCnf0MbwEuLQFu8hwCpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=O9bqicNxq91/rI8HPSpyx/t2asy1kb/EduuA36ib4kc=;
	b=DZRKvcE2rSgRiTBG7Tp9brjUfQlnBVvC+9CGlEIpLnu9EqORFx4v+7hol4mwBUl5Wpgk
	 McS6dMf22p1WTp0aYKMIVGfq9p2i+jfxMlOZEyvjhJS+Uf2PK9Ia0voJjfKMfwQEs1lRG
	 zUN8ca8zzgTc2B/xq4j5YFB0/gIqKKGYr3aD9Dlnj7q7zBzzxGnQlTHOV/RvV1Q87sH7G
	 WASs02I11oHkLwnX6ddVyGwzPXOL8CfjoL44jqKyPOzIcSTHabBWCGz3fDMY27BFldR/t
	 B5A4h2HcSZaTth9oQMmDBJHeZR+Oq2rYeaUkhTIeZAM0ALHhk70jytm7EyBEUveDODA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QhDazme1;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82779606A69F
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 04:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82779606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QhDazme1
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59f770a06so2574025ad.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 20:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797912632; x=1798517432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O9bqicNxq91/rI8HPSpyx/t2asy1kb/EduuA36ib4kc=;
        b=QhDazme1Fxd5dbvi3Nf95tjhZsgdXiPRaJQvTKhWjQEcuzVQTzaoz5zKQBfqFJ8T8r
         WgttAKN45LsUKsVWQfH4/itEx9DFtPRHdUCKSKrZrmUSQysQOKbfnQjRVerl9aDD5S/+
         nRYBS8Brk6+gJq0WPg9903xtJE1JuepkF7WLAwZHw9lt4srcPocsFRQW+6NP6hoEMrhp
         MUWW54k4jANCdJmouC5tyrRYWGr1JD45RIbCKpx/3nZGSz5zm0XvaKzngmezLmYz9vgU
         PEvQymdVEhHB2G/r1a2vh301R++U/euTo3kiI8Cj6HASWs62wlTbGPSJS7t2K0ieUF66
         2CBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912632; x=1798517432;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9bqicNxq91/rI8HPSpyx/t2asy1kb/EduuA36ib4kc=;
        b=pj60xR+vM3rDrLHADRakigeDpm6QvUfA5hE7ufdJcS0I3KJec/ZNQyGAZp7QoKCD4C
         89XaUkslJ6QrwqMKEGlVlQ5YjCXFPHqdM6x2AZBzJVbVmoWQ4GY4E0gdCopf/I/tXVUL
         UOpB6D/w9qvNag096qaoGBpZ9uWg9P9SeAt7Bw0mq7ChaaApikguUNz7oeV26Vuiv1vx
         KkK9dx1hoMzss61FbTlQa3ZNY0A4bCsxRaX/xYApBU5ShN0ZMFNGqlJxDWZzXPdjaC0o
         hV8ilxfkiwkwcBZ/8FyREOKf3QwwhYpfv/ELkunvYKbvep56sfnotTc2tCg9VXJQkG6z
         HMVA==
X-Forwarded-Encrypted: i=1; AL+hErGWMcIZ73G4he6gtQHbYdoOv7ayx21SB1BIGTnH6a+WmL9JG3z4+P+O6XlBERZhWh9i8A7IMiYZOtOIBZDc@vger.kernel.org
X-Gm-Message-State: AB4q+uHnXO9QotHEjqBwXJJMMA+7ZpnABqOFrPUejun9ZTNqtR2fDpU0
	ObAdS8mO9aq8ElkYBmhC1ZApW4CNIucN/VEFU4Ts3hFGm77IfggsGWH7f7W+wySU6vU=
X-Gm-Gg: AZFdTZe6kuQL339rvIu6XUShEB91egHfXVsoIvBg+hJx3FZWsf3gIDytWpx4JlQynWu
	opi/y/dzLpc5kRYutPJMRh02amYtgBuBdpBegRWtjkVA94y2jJH2zTnOnewFPuv3vFnExheTEGK
	DGPN8CW+SS9n4VeX0YXcG/KjTCiMeS0qjs+8mr3jLDdnWsZXRk4HjYzvNQKaZnPRCsDIOGSGSeB
	2gBPJL4bibuWDeGrAh7WlaqDGdLwq1OekW/n80AgnzZiyVJUn/z6oeaW7BAkXDaDKkipnHad3RH
	qXc426Cs4BKLJx7in8gNz7D7DFo4rQ+RQnA0LsNtyjFz3uNxawRIq4fiLPujN1aNu7q4FboPztM
	lS2HDKPIOQEDOUgwff9JqkE3CLzrK2XKG+ez+x1wHLItmNNItxanfSnVRWZlEyHgAlLsdhHtE55
	aHmPubWh0C6pa9CB198HgvPb7r3aHPMnEzuNYe69ijefHKUazJfLKvN7/1bIA6VuE1MuxuE9Iax
	UAT0FWTIUD3MjWMRS4GxsnqIenavc71zcxa7LBYCUiePe5yXh4YC9fOeF9XDKif9zL0Mb1lYwH9
	3vGAKT1WtNLtcxNmlC/FFmqKw/ZQHdT7OD2H/tDj50FzgVqBK6Lb4cKPHyylvE7EONhxxuiRSoC
	bJFJ3bdY3xI51WdYxyw==
X-Received: by 2002:a17:902:fc8e:b0:2f3:fd5a:8d3 with SMTP id d9443c01a7336-2f77227065bmr5875075ad.67.1797912631640;
        Mon, 21 Dec 2026 20:10:31 -0800 (PST)
Received: from [100.81.23.93] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm58449435ad.0.2026.12.21.20.10.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 20:10:31 -0800 (PST)
Message-ID: <8d4111f7-06eb-4132-ad05-e0b7a52c288f@bytedance.com>
Date: Tue, 22 Dec 2026 12:10:26 +0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to
 rw_semaphore
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Tejun Heo <tj@kernel.org>,
 Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
 <20261220214435.0564bd1652dcc1aeb64eb2c8@linux-foundation.org>
 <e413d2fe-61e9-4a97-a215-03104b05f3c9@bytedance.com>
 <20261221130534.5d259c40dee0122287bbc72f@linux-foundation.org>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <20261221130534.5d259c40dee0122287bbc72f@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 5:05 AM, Andrew Morton wrote:
> On Mon, 21 Dec 2026 14:12:27 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
> 
>> On 12/21/26 1:44 PM, Andrew Morton wrote:
>>> On Sun, 20 Dec 2026 19:48:42 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
>>>
>>>> Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
>>>> bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
>>>> concurrent cgwb_release_workfn() executions.
>>>>
>>>> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
>>>> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
>>>> writeback structures on the same bdi can execute concurrently across
>>>> CPUs.  Using a mutex serializes all of them: if one worker stalls in
>>>> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
>>>> cgwb_release_workfn() workers on that bdi block behind it, delaying
>>>> memcg/blkcg teardown across the host.  We have observed this in
>>>> production, with multiple cgwb_release_workfn() workers blocked in
>>>> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().
>>>>
>>>> All operations performed by cgwb_release_workfn() under the lock act on
>>>> per-wb state or are already synchronized internally (wb->work_lock is
>>>> per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
>>>> and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
>>>> exclusive synchronization against in-flight cgwb_release_workfn()
>>>> workers.
>>>
>>> Looks like a decent change just for more-concurrency reasons, but what
>>> is causing workers to get stuck like this?
>>
>> Inside cgwb_release_workfn(), wb_shutdown(wb) calls 
>> flush_delayed_work(&wb->dwork), waiting for any in-flight wb_workfn()
>> on that dying cgroup to finish.  On multi-tenant hosts, a single dying
>> cgroup can stall in wb_workfn() for minutes (e.g. draining a large dirty
>> backlog under tight blk-throttle/iocost limits or slow/degraded storage).
>>
> 
> I have a reliable repro for this stall.
> 
> tl;dr: your diagnosis is close but not fully accurate.  This patch
> doesn't help.  This problem and your colleague Jia's
> (https://lore.kernel.org/20261221144045.20429-1-zhujia.zj@bytedance.com)
> have almost the same root cause.  A workaround is to increase
> /sys/devices/virtual/workqueue/writeback/max_active.
> 
> - The stall is not a cgroup draining a large dirty backlog:
>   cgwb_release_workfn() runs only after the last reference to the
>   struct bdi_writeback is dropped, every attached inode holds one, so
>   there is nothing left to write.  The release waits because its final
>   wb_workfn() run, requested by wb_shutdown(), cannot start: all
>   max_active work items of the workqueue bdi_wq are other cgroups'
>   wb_workfn() instances asleep in blk_mq_get_tag().
> 
> - The stall lasts until IO completion lets one of the sleeping
>   wb_workfn() callers free up a bdi_wq slot.
> 
> - This rw_semaphore patch does not shorten the stall.  It moves the
>   wait from bdi->cgwb_release_mutex into wb_shutdown().
> 
> - Your stall and Jia's have the same root cause: code waits for a
>   wb_workfn() run and the device makes it slow.  They differ in where
>   the waiter is queued.
> 
> 
> A way to attack this might be to prevent exiting cgroups from getting
> stuck waiting for a bdi_wq slot when possible.  The common case is for
> this path to finally obtain that slot then to do nothing useful with it
> - there's no dirty memory, no writeback is in flight, wb->work_list is
> empty.
> 
> This won't help Jia's stall - there a waiter sits on one wb's
> work_list, not on a bdi_wq slot.  Fixing this looks...  more involved.
> 
> 
> 
> So I dunno.  Maintainers call, but my vote is "do nothing".  I don't
> many people are hitting this and you can work around it by increasing
> max_active.  Mainline defaults max_active to 1024 and your 5.15 kernel
> defaults to 256 so maybe the mainline default is enough.
> 
> 

Hi Andrew, Tejun, and Jan,

Thank you for digging into this, and especially to Andrew for putting
together the reproducer and pointing out what is actually happening.

You are right -- my earlier diagnosis was inaccurate, and converting
cgwb_release_mutex to a rw_semaphore only moves the wait into
wb_shutdown() without fixing the stall. Please drop this patch.

I checked our 5.15 production hosts: on our 2-NUMA machines, bdi_wq
currently allows 256 active items per node (512 total), whereas on
mainline it is 1024 total across nodes (512 per node on 2-NUMA, or
256 per node on 4-NUMA).

I will confirm the exact root cause on our production hosts first. If
a kernel fix (such as avoiding unnecessary bdi_wq scheduling in
wb_shutdown()) is still needed, I will test it against your reproducer
and follow up after the holidays.

Thanks again for the review and feedback, and happy holidays!

Best regards,
-- 
Julian Sun <sunjunchao@bytedance.com>
