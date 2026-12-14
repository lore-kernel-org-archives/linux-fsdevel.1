Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260863;
	b=n9LEPdvkGsMv8Pp+tNbk1BPauIE1Vzauv0ZhQz4FKqqIIPym/CaxbQDOzjBWKn8Ak9iF
	 Yrr+SKZk4pAx+CVpi1U+jR/Hve1bCQYpPg5GcRogv9KvggbRZTZ6bj1mxjz33xLtJRTpP
	 9j2j/5yurU8UPyxKTucdUJwIeMgsXgVQJhZFJdjXW6GhtTfU1TanWbD/9+DIHBbNhsBAH
	 +gBlD6FK/NkyIDha6woKEG4fvnNBb6KMMkK6trWN5ZwvrAtVGAPCF+Gi6/TnkPSTQQKnl
	 PFE89NsV2Jbcg2ETgu5xohy8QRS82yWr+KuQUUGNsMAmBhyLBSjfPYNy4UpnmgThh+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260863;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Mxu3xrkWgxvIfAN0WiW+2lQ5uVjKJ6XWpgTiP0yGusM=;
	b=br6L7KAfyOACTZJoVoSReuYq12Lx794X+xLq7M0R6mX/dzNwpeCozuf1cYBK9/ruOXU3
	 SSdVwiAONsQyUddlueuUCsHfBGP1yLGgPAoU7JOwT5p49RrMcSlk8Hd+rv2ZjwfnZlXZV
	 AXuY0h1A9QITJ0KBS+n5iOwomIV3UsriyDgWRnY5xUSMLNBHGsXSd9KLLlaFU4J5Os+B3
	 vCCEfgHDJvQKenrVo3cKgu/pfbajpoJjEhZpTckOLWZg/WY+HNtbDscBlLCM+DwizblxC
	 bykOGwRwUSj6WZd/diFdcOJAAUP1eLVSgZByBVNezqlgXfchKWszyykyQNJV/DzYdhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Kvp8uJJM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=do5U5Icz;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598A0606A330
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 15:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 598A0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Kvp8uJJM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=do5U5Icz
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 8642E13802A2
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:07:42 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:07:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797260862;
	 x=1797264462; bh=Mxu3xrkWgxvIfAN0WiW+2lQ5uVjKJ6XWpgTiP0yGusM=; b=
	Kvp8uJJM5QRGrrcIWrPHkNqoPFPKjIdnnx6WVuAUUcLV2wywE6k7o19f3Rpw/56c
	YpF0WDMkkT7kWrV+P5FWgsPMzsVWDLRcU3fTK6PbPX6wfneeBOLU4DXNGfCgcVDL
	FdO6pMSky0ZpUF8Zvqma7ey4vOy3jouMnDi34/TiyjHyBvCrh0ZOR/nSgBMn21AA
	Xz63qc2Wq30rkfr7Y7I9+Ez3ipA0j/RDj0/XlOyPIFoneneh5LCOH7ClCPUa8+RZ
	Z7yEHwtnHazrmv0ptsFg3jhUrQ/0p0V0GQOlzLosKocAsAQrujhaieSsbMUTgCnb
	FoIAQX7sIZhLzufQXW2Iig==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797260862; x=
	1797264462; bh=Mxu3xrkWgxvIfAN0WiW+2lQ5uVjKJ6XWpgTiP0yGusM=; b=d
	o5U5Icz8rb4Ym6NjXuMY/fSvsh84Te4mG73gxx7fpRo0SJGOQ0hc5yPkzI1DNR38
	zmIryhzjBs8WGuTEYhE3MpoVETEdQTPPc2dGShVVaXwFXYyNy6lviuTL3x3H+PlB
	2Tj3X5L60teYN+sZdn2eTHy1lhI7F8tHRevaU9M/oN+yXLf110KSK5VlwdUXkaRJ
	rojIRuLYAtnKWGt85Ac6Gi3DwC3TsL3yvOisgYFsAQZB6GTkPqGgtilO7Az8O+cI
	qapvITzq9/I/wEpLrNs+VMkUwxl0csnTZjPQLsgADmNiv9glQmN1PrVCBBQeI1rc
	l7rtmyEqVByoPYTwDsA/A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797260862; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:ai6zvLidNZvWqg6onpTSlsMl47AHam1SRVxSrzvt3v6h9iD
	dL/4k/F1psVEDIDIt2ExQEll8RY2BE3sfrObp6UZ3JvSHHLeHdV/AuehBxfn21YD
	bm/NSXczieJ1QOk6UIx4MdNFog3OlA1BhqmiEIDVlEc7seKUFztUA+Gdd4Ju6Ux3
	V+0GI+z6NAbEWtQqeyNIF2Yew2EdPt+0WpCv3f8rK1uEdXtnowU4uM8WWur4S0Em
	3r8j91Wk53RGFmL0EgkrDqzfPrgyvDO+Dmbc9rfJYry4NlgaJ8zMXaCuA0lseAuu
	/nzFEClyC1b+n40RvyNBThKNLkHaBRH3WBxNe0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gpRZZN8Y7b7TF0dXwVxHmTZI/QXb/WoP2msio7XlcpY=:FPC46p2Rg/sQD9u+3XekiBYyloPddfvKLXt1TvWbKWM=;
X-ME-Sender: <xms:PgYgaxzinaWYzh-ySAajYcZ-ENGaWxQwDUsjQApV1bsiH_BUlGVtkg>
    <xme:PgYga8FBvfKrSYj22PSkQ_iFdR_60ZhV__Sv_oGvWC7oX1098pTT-No9bpuPhImpL
    ykWSZDPUs22QT_wh8qvTPD2K2NZY2ZzTf08fzfAQoDvGmayz-ASoMf_>
X-ME-Proxy-Cause: dmFkZTFR0Ef1G7lPq+3gkMnpfjVbHCBPUnAAPJnIhVeuAtOjL5e0c18iVBD9dMvwWcda0t
    iPAWv7pHCrRUG+NHpTq8yltJkNUJtc5Dd3B+d2MgB1wYg1054GuRG/UW9VfSIl5ZhaPJO7
    ytBQJZF/TbyveJMZOe7ldfetuXr566Uc5COAojdRiz0z7YpOhXkgOZQSi/yjp6O+mBLJsQ
    QVgUls1Vl0L1nevh2Y2Ghl+OGUZZmHmmW3RnI96Y9DWgB5xkMcTbsFfL2odMsZJBIt7L9Y
    ZmQfAWv49EU/XEZqxppEMOzcxivohxP37N/QjeTYIXhbQ/eOXeln32TkpQpy8DeRhuF/eD
    q6AzO3cgyrpCy/UjdB0/8MrmuFNmXXMTsviUX60P5rTK8MnweonEagxFkl5FTy0dL/XxbT
    Skbf37G/CsntFnXBO14J6SUtQ1GIL/fwswejQUmTk+Lk4o6AwUzppb7EHfx4uVNdskL13e
    yFJ+8slYQ23lMtBKQ9p9keeiEdHIRapKgNnzp3jsmYnak+EbaYKB9Jy47oTXwkiT/VXPHK
    AYSOiWSZWADp/clz37we+ZnWhjm/CpiQwHsA+mjAy0/L8y4G93+rI4YgSaVwGjHkEEFpA/
    KOwIWNVktAPpVqt6YdvV2mL9zcnGA599p8G7Lwl5uxFhd529PJSdEyuXcWxw
X-ME-Proxy: <xmx:PgYga0_nqR5YRKlN52POL9f9WJMdnT-2qNt_6N0pdYsUPaOSiodzrQ>
    <xmx:PgYga1rQ-Hbo-1IEOp5r1SxsxAsjaH99tYtBu7_Mw0naoSJx6cP-xw>
    <xmx:PgYga1naUqgulDaJzO8QhJhL0SXDK-4iqfO4GwRzeoOCYco1GLDkQA>
    <xmx:PgYga0gv8Ip6qa7pTUw-SprqFJTC8x3ypTyoFlFUkmDpA4_2hO5SDw>
    <xmx:PgYga15BO2iCFatUPAaVIjEe15zh1_6cUmrk4_37-ZMzRtUK6Kuo1qUk>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id EF753B6006E; Mon, 14 Dec 2026 10:07:41 -0500 (EST)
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
X-ThreadId: AUWvruQBb7yg
Date: Mon, 14 Dec 2026 10:07:21 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <1797091728.c26794b4cf627c7a@bacik.io>
In-Reply-To: <ax1vQOdPl869mgXc@redhat.com>
References: <20261211-b4-pidfs-ppid-v1-1-222cf81f958f@bacik.io>
 <ax1vQOdPl869mgXc@redhat.com>
Subject: Re: [PATCH] pidfs: don't report ppid 0 for a task being reaped
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Dec 12, 2026 at 04:58:56PM +0100, Oleg Nesterov wrote:
> Confused... can't pidfs_task_owns_pid() simply check
> 
> 	task_pid(task) == pid;
> 
> ?

That would fix this, but then we can spin on exec.  exchange_tids() swaps
the lists before it updates ->thread_pid, so if we find the new leader in
between, we start over until the exec'ing thread has done the update.  On
PREEMPT_RT we may be the RT task that preempted it, and then that never
happens.

Starting over on NULL is fine, because __change_pid() has already taken the
task off the list by then.  I can move the pid_alive() check into
pidfs_task_owns_pid() if you think that's clearer.  Thanks,

Josef
