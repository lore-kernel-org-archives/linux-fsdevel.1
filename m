Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356350;
	b=PKBhp+oqZFQ2SQdy2/rraoSm9U0jMbkKjvwP+iLjuVnML7cwFNVyl9KputPzn/S0srlO
	 z3Gsz/laXMkvKHYsNnxqhrAY93gh6sHiwKEaOBryhnJP4OXAGFFoAMc7JEAXIYuScjeQx
	 E4RTwej65Z6DRP/TvDW8KfXT5ukyU+yehp4ePp22k1WzQsIYTCsQ/cq2VxzINHIH2T35i
	 gyTTODHSuGn8Rj4PnxRdQoEh9i3AKN0uiQOG5mfrpRcZLEONK9ejcqS4TrkZ5xT+V9c0y
	 2PUMKJCRyXT852RNmzKajVLz42fCgGteGvh+KRRHvLGP/dFkcFnfxSV5kHhSqjzXr5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
	b=ifxrSNCEp+kQ2q7UwPL4bedjeHt+5sZ72b3GPxvpbTKz290Sdau8058FGhs/JR8WRJid
	 Ft8ClEMowCHAI1qCTDRATcBrKUrbnqEEyWo+rKP7Ws16/rfnfwoeto50zx1+44xWT2E4A
	 GTMAeenvcQSTm0Ywp+ZURFtwnqJch5VZ2o/YHTv/NDRJRQE4eHU9H21xPspOcIhVe+c5p
	 x6B9HnARM6fVK2E/7Jv+5JE+4UzP2diK4G0WVPf7LKOE2NcULahL/yl0Z2lSSoO1wbhXI
	 yQH/xAf1JsvXkSTDrub3TxrYxddF3IP9qoRUDmmm8/1xQA1FmtXCBAeNR4wyrqgFi4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fh8Nt7zV;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6132A606A330
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 03:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6132A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fh8Nt7zV
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b439e37813so360604a91.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 19:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356350; x=1796961150; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=fh8Nt7zV9MwPMwX6ixXMmxsJhfQXmNUQH1XerCF7Ma0Q1UDLWQku3FaghvDYS304+v
         wnWymajLc6HU3Ll7nyacGIrFG1U5fV4kpU4LLA+kILRy+UMFo2J8k5Sr2UP5QXD8HL07
         W9I99xlU00H4ZvvivJKZowaUXpZ5gdgpi9/+dpFQE+ID6MzULrYcT+KHPC9nxkJyOhmQ
         vwznxWzbPRXzakoRmQMbijwSscTCD3Wa+OF9+VfaSe3zQJGRlgqk6Hq1b3cbPh1qjLRX
         99AjBUIX4c961VRhb0caYqlr6ZkN9lagOOrbPLsBSypZUAYgSyFLeT+dRtu/p1UMQ8g9
         2pqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356350; x=1796961150;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=byYWYTDwt7lhO/gDWDPaLehsWFH2MZn6RVBHSo4ZjqLOEil96n2DkM2Fetp1XE0hsk
         u2Bky3F6+3Snl93UiF6jePvPpbmyHptXw7KPSR1VnPj2V6XIdwKgHLHApRWcaHc8fBuD
         uI7G1wYJlouluSGEvqdj3CXnCsOS3qYpQxVMr7im+maCfN9UILCCwcRVbyDIqC9ExzwY
         o7fzuWujjcdQAVLdZzB9MlsctsoZ98LKaCmmZ3zZX4p3m3FgQnSh1N22SzmAFkCOfo2z
         iwHQ8AhMaURaLVZyaKI1VYINz2UxzL9u4KWgwbxrtZ2XUN4UgDfB4c91C03YUiwwV9Ag
         pI+g==
X-Forwarded-Encrypted: i=1; AL+hErEaQ/YeAN9u/iSiadZh+B2tnVLg5KesIiQMH2lC08HJfC7mMPcO9eB4njrm60JBGs8CyT+VPdRDHJUHcg/R@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bl5b4tEFS+qnzKldYcwNk51tvMKYcXuuxbWwTIssUWjL6hW7K
	HGaXAcapQGlQPmymzTWwPu5cyfIpXK0gPB3Cp/qmgP1oe29ODDiEI9Db
X-Gm-Gg: AZFdTZeXES3ox6S8v8hikNQRfbPKVtkCsKd2bIcOZmIqHzdCG4bl+jrNvWaEqvu8k8e
	+dInCD4YWsxufz3Yojv6PI4QfhJnZ9XiWhIYFSl/TN+HPBo8hVOqKYjWwhdSUffBrMOYd8OHaus
	iZ+FHH1ftvgi4UzVw+WlelsyDA6UX4lUazdk95t3YLljQ/NRYZSdxh70EKyzvSirMSm8BZOcF6W
	p7d19YTsrlSEctq/gI2PpwWhIYNt0NPW9gQCi2n71iEu83TTzTlOUBCBhDo69o7uM75lqVwSxYV
	/w0/B5tazUJl5vH0cm1S1eNHAcxYIlVsClywQ/MwrN+LDogReUzC8nb6JDzi0a4GgrYUQXnLkVr
	Un0BRs1Ss7pzYMgmGYwRZBN7myLp2QcFxbHHEWySnvoCRvurtEx5DDy3UjNzcOj9og8gyC0XxSR
	9ynwHtPqb1fyMvcgVhirHRmRVZUh0chx/8UFeyEJr0MzcVG7PB5zwq5aN9fQ5hy8vSfZUFtLh+/
	m0JZkvZv531/ZExeVwMHf6p+BMq4oAU24SS0/zIr5cbN0FBhcdheLsylBUHh0mpet0pPVIUNHMz
	32Clywr8fklwckHbNpyCEry5toefju5rPSVTK+Tt2a1d2oXQPaw5VN2pyfP0q2iTPouJH7/ThDw
	tVwjCmBYjhDIPE2/V4mKNu+xXd1NyEDtN4IM=
X-Received: by 2002:a17:90b:1650:b0:3ac:c98e:345e with SMTP id 98e67ed59e1d1-3b5e064624amr476629a91.45.1796356349592;
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm1653687a91.1.2026.12.03.19.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 03:52:28 +0000
Message-Id: <DNBN6HYLSK0C.2Y915DYJ40L34@gmail.com>
Cc: "Alexei Starovoitov" <ast@kernel.org>, "Konstantin Ryabitsev"
 <konstantin@linuxfoundation.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Vishal Verma" <vishal.l.verma@intel.com>, "Dave Jiang"
 <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>,
 "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Tejun
 Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Changwoo Min"
 <changwoo@igalia.com>, "Josh Don" <joshdon@google.com>, "Vineeth Pillai"
 <vineethrp@google.com>, "Peilin Ye" <yepeilin@google.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Lee Trager" <ltrager@nvidia.com>, "Balbir Singh"
 <balbirs@nvidia.com>, "Shameer Kolothum" <skolothumtho@nvidia.com>,
 "Himadri Chhaya-Shailesh" <himadrics@protonmail.com>, "NchangRoy"
 <royfru44@gmail.com>, <bpf@vger.kernel.org>, <sched-ext@lists.linux.dev>,
 <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrea Righi" <arighi@nvidia.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
 <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com> <axESaU7dczuVf6Jt@gpd4>
In-Reply-To: <axESaU7dczuVf6Jt@gpd4>

On Thu Dec 3, 2026 at 6:55 AM UTC, Andrea Righi wrote:
> Hi Alexei,
>
> On Thu, Dec 03, 2026 at 04:25:33AM +0000, Alexei Starovoitov wrote:
> ...
>> Only half of the patches reached bpf list.
>> In this shape is unreviewable.
>
> I'm hitting this issue quite often recently with kernel.org addresses
> that forward to Gmail. I checked the bounces and Gmail rejected your
> copies of the cover letter, 2/5 and 5/5 after forwarding through
> ast@kernel.org, reporting an SPF failure for kernel.org.
>
> But it looks like all five patches and the cover letter reached the BPF
> list:
> https://lore.kernel.org/bpf/20261202182648.2239421-1-arighi@nvidia.com

Sigh. gmail oh well.
Pls resend.

