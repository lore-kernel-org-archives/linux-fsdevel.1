Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864522;
	b=eeypw9RgIBAaGE0qUWviZ+YZ7nRgVLa1ocy1DC/MTdzyV087A27Xd463LQw9cREBsStV
	 J27XMJ9XWw8dR8YRSITeR+WVZ2XCgp7UwfFVgiiTUGMYnOsMdkqXaJv4+xlnLsQ0hI2dF
	 0Zasep0zCJPYQul1AR+ePQJNjQ0V78W0KT+Lrid+bqzr0g6HNMeaRxRg1BlWKQiXPYKfH
	 bhzP0nxxCp+O/XzVj1N3vyJVUVIZsQostYoJqGiXFrtcFSUPzrS9NJXz0xxn5eXhAaApD
	 AhAr9nkcnn+vV83hZZLOwrQ0bstRvh2WGUGSqIUmkF+qOQoFG9PjOtae6dyDImC+trQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
	b=fcoBgqEoNyijTbEbPUO12NNZ5ktjNM1SytArJg3Y4vA/qUnkO3rxhPieeTuiC9F01FRD
	 okIXCZ8ul3DTCH3AJj39FC27gDDyrJPphItJQjGdxzxgttk2hRqOQiGkpdjP0KIDS+Mla
	 abI0wQH8FByP0XFRgAA9WtB8y1shRxHAYjHyJgcccRvLTssXoiS66E410NdADaxEpe9uk
	 tfrFkLBSUQCPeuB8CqKjnMRzchetGLmMRiVT7uU0Y1y082ldomDeb7v9GG8ZZzSdBPL64
	 nlRgwJUMPLW9VxTDtwV9qHXcsF5ide2hD5bTpiqjFY21nD0mDKTcF8H2seMRD5GyGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sZ3gU606;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4BA606A688
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4BA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sZ3gU606
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso43083895e9.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 06:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864521; x=1798469321; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
        b=sZ3gU606AoSmw3mQ3uFga+t8dGa1oDwGRAlms0rhexP6tnOrR/ZHQiAFTvYtS0qwCc
         OhQ40P3/37l/T75ZodCNic1AqlzOKOSa/KTrsCDdczzbeEtoQDZV87kfslQHppPxFCsK
         OuF0ezZ5jcFAh1L2fkLUX5ogBgK1MBthVbjPY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864521; x=1798469321;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
        b=MvWPeXJw/hreL/6rLR5v+E28nlfasHJ6F30sBfszJfgzN8LY9p607m2ZsbgN++s9Cj
         LMl1lbc9+Nguvwrk1OWRI/r8cfSXf9pXWPFulYi9g+nB04i9l3dS95GofweLmSaxayyk
         cijjJflU3Ql1k+E6ZuyEqXIEMszTrQOU1lG/YpDtvauShrf0hokADlxp/KMunGE7REJM
         9TBRf+lsPK/sI+26yvg2Trx0eeObRvl9ttqYwpQBi7L6Oh/hVMxbjyFCf3dmtKSCMfCX
         bGiTZigQiscQOXmSj+gGCLFVST0egInL+121s9c05myvTPPuYAk+nUzDsbBLgPkPoQdI
         sADg==
X-Forwarded-Encrypted: i=1; AL+hErHpq2xo/ykRgrz656Ki46tD5B7jJWJEUP3d9465J8lfykosqI4XbeTbgEIWp+1R1QhBcL9eOOfz8ozPIaAQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEfCq6N3HWMfwKbH6omfzI3/hYmcxfrOBQQegr6kqTZ25y6a5Zk
	EjUYxbrMIOEkatwxExd4oQYZrDKpBLhCqOI5+FFkCmmQDQ43rwcG0jK04LUbwsg11N4=
X-Gm-Gg: AZFdTZeU1wWx8cDxzatQ2a8yestMeqq6g2HTTrkU8uQkQyAk/sJhP/Y7RH7f1TSDVbw
	LrxlAgL8pwXX3YgDMoNSk8uOZMO9qzywmfRKkM/qlpqEHPVICnMF3+Kp8D+StYDk3uLxpyvv66J
	oj3bMydDLJRpycvNAQA1shrTjhaRrfKnAIpYKFit8a6FsfrcFF7k/PqFpI+01zQiQ4OdUY73jx8
	VdfoU0jO34X+tSmSjrLBRqn/R40Z7V/g104h7DayIGmNC04TWAkLSgfbtJA37JlO6MLTekzIkWs
	67nv9g+lD57Ks7hbvZ61YQYO8gO7aEoKMWAYRv5uWm95BD0Il+BbGcDKibx5M5mFF1ixt8Y0ix6
	UY8EFhu/t2UPfbvDABUHLUDXI71DfavE+hU3uqteFkRrMBWN1A+OLZs3M6weg5COjQXk4vMlc28
	R4NBWuHXzHvwXepTEIsievwm3x1dyjzVfaH+UZEGcO/0zMz970fbyvttcI0w/9REq2Afy8k8FSn
	sLXJ/7sdemakNRBwZJZL2mm+E3v0wk+nRn4ehy2pyXssDdoqcVBBv5qIYQ8BD0OTChdpgHxYJe5
	DhF7aapWFbuhbt6Y+XFQI/4DY9JKEeurcsaggeU/tyTl82AotViZ/vN4T7tNvJi0NjXi9zi8dTl
	bOMA8cAMOYPTfiBm9ocOYwHAHQDlxdY8qhCjcVcLnPK4VbeB/4JarimaBDI+rfqM5lYRPo6bhgx
	RgWiiega8R/AG/tzMGERmDaG77NRJxngDlSR8oOjRiFyZQkw7kBUBmdKrYvNy1h5pKDfRqziqJx
	jto6KDAI+Ya5MEAkzANhBc2oP1RsrY=
X-Received: by 2002:a05:600c:c171:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdb258b2a6mr105881735e9.26.1797864520602;
        Mon, 21 Dec 2026 06:48:40 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm260144255e9.2.2026.12.21.06.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:48:39 -0800 (PST)
Date: Mon, 21 Dec 2026 14:48:37 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: miklos@szeredi.hu, gmaglione@redhat.com, vgoyal@redhat.com,
	stefanha@redhat.com, eperezma@redhat.com,
	fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	liwang@kylinos.cn, kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Message-ID: <ayk8RbuDZdUL012q@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <ayLhBzc-b5uZvNlj@chrisdown.name>
 <OS3PR01MB10251BE5282C15DAB7DB74745E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <OS3PR01MB10251BE5282C15DAB7DB74745E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Jiaming,

Jiaming Fan writes:
>How about splitting this into two patches?
>
>Keep the minimal fix for stable backports, and then unify the two paths in a follow-up patch.

Sure, that sounds good to me. I'll do it that way in v2.

Thanks!

Chris
