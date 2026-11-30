Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055799;
	b=c0sY4WvYdOYhlitpXweRWnh6s3s5fQSNyOHM2UoSx0tUV40e6E8MTIIND/LpA7zhh+SN
	 t83fnyC1ePILOnwDbGVRGkbtV0qpDMoKJupsXMs8P0Z1A7Qh2okU2MCnzI5TSpC8fzvrV
	 NCPhap6KHxrwwnAI0QAimEmAT1ma+43DvtYN4GJ4qEd/jitq+ZbZbQ1HzPje0VSMnnhsV
	 XXTMPApizKwNG+OOcGvBiOthqafNOuq6sg+jWINTBzq3X4ZhmW7k+B2y6OA8BckqZSmr6
	 afHM8efqdauBhw1DTvn8s1CMWm2F2OX+kQf6lCIiRbE2KjTmdpfHfNAvmubxyMQ1m8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055799;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=1PPwEhYxEzYd2A+kVzkit13Z4W/Fq1FjgWe00g4urvM=;
	b=41/zZCVvpltmuo+ZVmysubr24pApCeKSrfmuOE9JUFALXBzJfAo39YqCI3w+LR4WFF0H
	 2byCCSrGN95CRO+e+fKHLCNWB6+8i9ltZw8RmOUqsNZXb4jwObQLM56x4dPa9SmpYDhQU
	 YMMuqVJT+GJ22MxPmO7cdI23JdtDRitxBEezt0WJ6BPo6ThH7BAhDQrVVfOX8ViCr73fv
	 3a0d0PmdnPbGXK+aCuAdi0KctKrnK+fFSBsqowlHRK4gPfaaX+jbfOseBdP88oe9ZATWm
	 BiG6lwFoS3v7ec8a452pUMOeOJ5Dp6Qe2drqcIiCFYqnTTTVatV+oVlxXr8mD1vmNOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Mo4WIusP;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF07C606A684;
	Mon, 30 Nov 2026 16:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF07C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Mo4WIusP
Received: from omf04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F1334140AF5;
	Mon, 30 Nov 2026 16:23:08 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf04.hostedemail.com (Postfix) with ESMTPA id 9C7BD20027;
	Mon, 30 Nov 2026 16:23:03 +0000 (UTC)
Date: Mon, 30 Nov 2026 11:23:02 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 peterz@infradead.org, linux-kernel@vger.kernel.org, mingo@redhat.com,
 juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, paulmck@kernel.org,
 boqun@kernel.org, shuah@kernel.org, kees@kernel.org,
 viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, oleg@redhat.com,
 bestswngs@gmail.com, xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/17] sched/mmcid: Give no concurrency ID to user
 workers
Message-ID: <20261130112302.163361f9@gandalf.local.home>
In-Reply-To: <87y0abqp5f.ffs@fw13>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
	<11039c504295ef6ee0eef55981993d8f5d1f40ce.1794932121.git.mathieu.desnoyers@efficios.com>
	<87y0abqp5f.ffs@fw13>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 9C7BD20027
X-Stat-Signature: rchr94h5iwy1br8yh5cnsxmhnffiszrc
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/f7X7Zj6Ghv4XR5L2UWHJCJb3vYy9CsqI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=1PPwEhYxEzYd2A+kVzkit13Z4W/Fq1FjgWe00g4urvM=; b=Mo4WIusP7+AtaW1p+itS56J+isaKykw0xwEoaEpJFL9+9uED07LhafvBhRKMKscjuFULFbih9phM+A0WM/m9EzJOhlkqLTbhF2MoT7hwM8VGBrXcXS8USnPwpx+eTeuxIJ53B3ODHpURby15lejs49QgRT4eKFfSqP3G4YvTWkg=
X-HE-Tag: 1796055783-860768
X-HE-Meta: U2FsdGVkX18bPD9DRvVasPu8franoTJOinUWNiPgv2QMA+Njv3AUpV6stbCQQRCcSDbwsPyai2XRjrLKOuRUiyhpH7MBP2aJ2s0KBfU6b1CVPPHm5aSiWy2kARStutsoDKg4WH4ELrfBEcwbyHLMw/hsnEexR/RbPivJC97dok+yOr3/zOWaBxMvvjGg0m98lYqg5sxipSjrtkI1b7a6EIMkFyIJ75qKxegZ4ToIpmh/uk3qsCdscflzEvF4F23SAYIzRgPUNCjqLgYwHdestjDCPVgnhMVRlzEg2XfGKZQ1WAAw83Enn1F/Mj2cqz1/sKC2mTUHkrBVN/QIQPafHL+SBdYgmqNQ

On Sun, 29 Nov 2026 22:54:52 +0100
Thomas Gleixner <tglx@kernel.org> wrote:

> > Fix this by not making a user worker a user of the CIDs. Kernel threads
> > are already left out, as they have no mm.
> >
> > Fixes: af7f588d8f73 ("sched: Introduce per-memory-map concurrency ID")  
> 
> That's not a fix. That's an optimization and has zero impact on
> correctness.

I wonder if we should have a new tag called "Optimizes:" for those cases
where a patch just makes something faster but not "more correct".

I feel a lot of people add "Fixes" whenever they find a better
implementation to do the same thing. This can be misleading, because the
new implementation may actually introduce bugs.

Having a way to differentiate updates that actually fix the behavior from
those that make things faster would be good to know. If you are interested
in a more stable kernel, you just backport the Fixes tags. If you are
interested in a particular part of the kernel working faster (or just want
the fastest kernel where you may sacrifice stability), then you can
backport all the "Optimizes" tags.

Hmm.

-- Steve
