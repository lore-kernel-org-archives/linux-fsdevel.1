Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509373;
	b=mB0Ug8DyvR+J8wZh6HQ3QiMDPULL8eKi73FnwMOniOIwYHzIdFUgU3nrKlm4CjCe4hBr
	 x3cJ7516sGW+B8wFIs3z6ggi6YcmXt/YTk+KGQ0iyUJy3Cu1aqEEFNkmjwsVusAaPnQu9
	 8OdjeMnSKc4WWfLEmQMs9CmkFIz0SMCh+1LmRMzD48A2BGtf2LqEK74h56OJxSulSGghx
	 tutmT6bhjN3asv0Zlc+wWot6eULp0UWQNOHproyYh0LIoC1yvNkdbd1+OVSQ6zSLY8+h7
	 Y0BA8JMssrM5PYMuLd9pgn64GFU6ROb0ps1FfCoFnLP8IBKUHSgoGDIHPsIyiDQmB7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509373;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fPjGbRDXwpCYkJD1GNKtKk4C0gTt1tKmk9t9yWf4n/U=;
	b=YtYezoTY2ev5wtmFr9mTL5+Cb38BoGEzBf6A/TxeNzfe5I2njcPV/KRnwfB05iKjy8ku
	 aVe2eb//0xTibM6SwsC9iFVmGnHYaCRV2X0+rYSRr6F7C22JIMpsXhuVwbl5qAbsOgXcq
	 xWlpYuz4dER6NWzqYhNr4sinD8uu8g1f9TIf+fOe958i2jKkrbKcEuJ3CRSwwn8T4KbKL
	 oOfg4jRZKaZkLDgyE0k7LZ34fWwIduEAvu2ZMv/XlGQZX1YQlf/O8FSyyFGRMGzYFZQvq
	 LTRxS17Xrn6ykXCiAs9mv0biF9NrlGOsj35uPbIz6aoB1+eJX5zwNRVTwTo0Xl2IS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pdeJEmP2;
	arc=none smtp.remote-ip=91.218.175.207
Received: from mta0.migadu.com (out-207.mta0.migadu.com [91.218.175.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99B6606A337
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 12:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99B6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pdeJEmP2
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0vzVfFvx5WHAy52qmS9K6G2f3du/qTPqeE3OKoqUrRw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797509369; v=1; x=1798114169;
 b=pdeJEmP2whmO/O4Awdp6OS+qIUhefWvtmBtirNpGNCOwedyakuKFkPQPAazoBSaMds3TxImG
 n7/D9jzXwDfLmX7T5l2D73yoTVd0b6IrS7W85sMUwvwdNUxZq6+jouTuuUMven1ll5p9Hxdabrm
 Nu8bKkPmNjs+q9D4B7CIksLQ=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ab7b91929d90ba7d;
	Thu, 17 Dec 2026 12:09:29 +0000
X-Mizu-Trace-ID: ab7b91929d90ba7d
X-Migadu-Flow: FLOW_OUT
Message-ID: <e8656602-d579-46b9-8ba2-aacf2d3aaa44@linux.dev>
Date: Thu, 17 Dec 2026 20:09:18 +0800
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
Subject: Re: [PATCH 04/13] cgroup: Add css_task_iter_clear_cur_cset()
To: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>,
 Zhan Xusheng <zhanxusheng1024@gmail.com>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-5-tj@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261215205342.1042564-5-tj@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/2026 4:53 AM, Tejun Heo wrote:
> css_task_iter pins the css_set it is walking and links itself on the
> css_set's ->task_iters so that a leaving task can be skipped. This is undone
> in three places: where the iterator moves on to the next css_set, at the end
> of the walk and in css_task_iter_end().
> 
> Gather them into css_task_iter_clear_cur_cset(), which also clears
> ->task_pos as it points into the css_set. This will make it easier to
> separate the walking of css_sets from css_task_iter. No functional change.
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> ---
>   kernel/cgroup/cgroup.c | 33 +++++++++++++++++++++------------
>   1 file changed, 21 insertions(+), 12 deletions(-)
> 
> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index 7d2f08887118..5268f430bf37 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -5326,6 +5326,24 @@ bool css_has_online_children(struct cgroup_subsys_state *css)
>   	return ret;
>   }
>   
> +/**
> + * css_task_iter_clear_cur_cset - Drop the css_set a task iterator is walking
> + * @it: the iterator of interest
> + *
> + * Unregister @it from the css_set it is walking, if any, and unpin the css_set.
> + */
> +static void css_task_iter_clear_cur_cset(struct css_task_iter *it)
> +{
> +	lockdep_assert_held(&css_set_lock);
> +
> +	if (it->cur_cset) {
> +		list_del(&it->iters_node);
> +		put_css_set_locked(it->cur_cset);
> +		it->cur_cset = NULL;
> +	}
> +	it->task_pos = NULL;
> +}
> +
>   static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
>   {
>   	struct list_head *l;
> @@ -5392,18 +5410,13 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
>   
>   	cset = css_task_iter_next_css_set(it);
>   	if (!cset) {
> -		it->task_pos = NULL;
>   		/*
>   		 * The walk is over. Drop the css_sets now as the iterator may
>   		 * stay around for long, e.g. in an open cgroup.procs file
>   		 * which was read to the end, and would keep them from being
>   		 * freed.
>   		 */
> -		if (it->cur_cset) {
> -			list_del(&it->iters_node);
> -			put_css_set_locked(it->cur_cset);
> -			it->cur_cset = NULL;
> -		}
> +		css_task_iter_clear_cur_cset(it);
>   		if (it->cur_dcset) {
>   			put_css_set_locked(it->cur_dcset);
>   			it->cur_dcset = NULL;
> @@ -5426,10 +5439,7 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
>   	 * walked and making css_set_move_task() advance iterators whose
>   	 * next task is leaving.
>   	 */
> -	if (it->cur_cset) {
> -		list_del(&it->iters_node);
> -		put_css_set_locked(it->cur_cset);
> -	}
> +	css_task_iter_clear_cur_cset(it);
>   	get_css_set(cset);
>   	it->cur_cset = cset;
>   	list_add(&it->iters_node, &cset->task_iters);
> @@ -5600,8 +5610,7 @@ void css_task_iter_end(struct css_task_iter *it)
>   
>   	if (it->cur_cset) {
>   		spin_lock_irqsave(&css_set_lock, irqflags);
> -		list_del(&it->iters_node);
> -		put_css_set_locked(it->cur_cset);
> +		css_task_iter_clear_cur_cset(it);
>   		spin_unlock_irqrestore(&css_set_lock, irqflags);
>   	}
>   

LGTM.

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

-- 
Best regards
Ridong

