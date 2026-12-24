Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798096842;
	b=oV3qHwp7qbu6p5+S+POdB5zI4LNE6sWuRaRjSRYc+x9dfV43kxGY/kBUrymGfH64Q9m+
	 3jH5bkNrDN+4qE2aenMTTrEszMRFwd5vTAYoQI+Mwz9zRvankb3hWGSNMIJk8G2JBCNtL
	 gFiPTVSQRlskiKFc33H3jd0ttR+a49iAGBZNnMB+QUmQ7asw9cw/C2igkKEpjQ+qZm5vE
	 8Qh9AtoQh/eYE753Y7DvYvyhjPIxsWvfaXCwKnKiLbbTJe4Ltjbh32+TDPeGe+YDb1VKl
	 GS+5uAI0Xm/O4YQ8m19bjaUGCt/BDsf6ohn6NMYuYptINglDBq4M09poRP/suordIcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
	b=R6CS/ykxOCx8ufBLKQBpTGvaqM/xlbw7J/dvDkOG+yauxlM2+2hsAwl3CxCu+tQGWwKb
	 L5NsiCXmEWOhZ6tYiUnCj1w8a2EMA1mP8gGHrpKvPauNHKKDImJqiFlaqXOoG3MCqrc+B
	 3SOYcn4UC/xdu/Vs9An0ZpZdtFjhDC5Y5EAGI70NakbjXcXiToZpXULmM6Y+YvzPM2exi
	 u762ZJt3lq/sKLtCo7czrWMlW9ZdhafbkqLQAHlQ0/8kLfvj2DP8qccAblBsBQLw/F//e
	 fcfbn1H64YFInDNRjf76/KfTAK4Nc9o+EAJuoHzBIBZmVH1O0bbTOWwZ1KeB5lrIfFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRdWMgu8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290E4606A321
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 07:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290E4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRdWMgu8
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so1756909a91.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 23:20:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798096841; cv=none;
        d=google.com; s=arc-20260327;
        b=IY9wrh9/hCEMwZ6i07FYZVBtTisqHeh/t62IN6jM7yoaMvfoNBraKPYvtWvKpG+P9e
         4PH1L2cGK14yAFVVfGxPkkVgzmYVbw+Tgyy4Ws66VPMMKLvQW19kHCJ6qoScdANpPIMr
         sImHXg4xuliGG+GqtG6MiOFL97xtvtZvWj5GcuMwNNtMujYhmzrbFicIp+fG6nx5zgww
         LvvX1VgfGnOioKJ/sLoGk/xFYOzBGERojrYbGfCKHiyI6fKF7WEgeaSNgC8sU9TU4B3j
         ea61x531Zx5/MQTGcjx/f3qEcLUt9y91eb3/JJJ35P9d03ivILVUVbSTCgobtJ9ibUMr
         yutQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
        fh=61WV982DtEvsL9NsINbb+SxgksMJgBGZP0xKT+2Airs=;
        b=DvoGiurIfe/I1uhmlf6Olu9qOrfxOI8eYqd5TS+sFFTzY6Otl+WwSvMWarNRtm8j/a
         M9ge1aL5EnjpKVbHWU3GAaNYKDfRYOE8ZvN1q0kb2XxO/5iVRL4/tbdqJHuRhNG9Ce5q
         g7UD/1sH1bAkV8jalK1FwDjm3IHVp6z/fpmL3AoKlRRj5BQ2/WCnBG43aNs3/guO3fux
         g728rx9ONhdIIhFCcc0ulgG+eQdTi06eg00900jDorIx2i2AYoq5ykmPrvM6G7bu7/pE
         AtF7uA4QzDDlS2yju9CsP0W+pcZA/HXbE+yvN68qYtLzl/3i4qhfFHGYsleIDt55Jeey
         oPXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798096841; x=1798701641; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
        b=qRdWMgu8Tv2PhuzPl8KKOmnhrZZXoK9XFxVtm1wG9R6qRJkYgcRybwlhz4ySwsHixo
         la7FB1mtSsOoLhwOuI/M2J6hhTwv8rtxe1LGkjVXn/FkDwnABA8DkLALUXgIslDH7e1a
         QwAo1Jv49/SnMu5igqR5TDmjtbUbGrSUg6fhEscBShskPJ5DJkFnPoaeG/Tyzc1VBC3I
         aO6Ot96/I7vpIecee2t6uS+/zIvg9GfVEk8zLGYMMcBso+R65xlnFCCmYXlZ0hAQ+VRK
         ufTEyV/ZaMOm5uoyKqEjtvretBZyOQXZkBUlWQr1JlxqbJ3DNVZV/ATdnSMCcxNVPDXo
         iAng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096841; x=1798701641;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
        b=qnRhiLGQ2UZj5cbtiIOW/Vpmu941DWUI6C94JQXb0L2lHbTK9IsfVL+VOnhWcMcxHe
         CLgkEJ6bkXa1HjC6/kICMln+EThXjgTPGnUqZgWOJo0ZMkPAjs1xZS5fPKuUdTo7Xx80
         DjvzWJUw8MMVAqr8Q9ebP0L7yeao4Ezf5fb98raWAHK064eVKxPeywYX9QIZuDWtTYAL
         qv2lkLv9/+ogQYr5HtrxJbaZ4W0hhNzKy5kZxVK0sKj/H1JJZehocrY7u5w7E1NPVKyk
         h+fNHYTPCyDE/RIiGy0JTD3P0XbOM3QNwei3Ar53SEq1NUYJatDE3cGq1e8Ls6PaPQ1c
         ZSmw==
X-Gm-Message-State: AB4q+uGAiF8WMAQQEtDbOj3I+kIeGDMShsH2PGWGPlNmEnucnMi1yU1J
	+briWTMPPQp3qn4XFwOBfQ/3o6yCwN6mYUHNLHKyQfS+lZyi8twI6tU7tjZC/jbxxjxOIvNB12G
	zKCVYVFnxkXNVwzay5rUoN1yPNulD5g==
X-Gm-Gg: AZFdTZeDcqz9Gz/zxmtiMsLNwyw6pu71X0+s+/O8u8Yedwr15cY1WoCjlE4yb5pCJPY
	S96tfDFkf6iH/39BRsau3QcHy6VO5XHOaAY69SbqDqBG0tM3JgmSOhr/o1KpoKYe+4dFh3dIy5N
	UgbPFy3SFk1NVBAABo9Jcc80KotM56LVsQGuP8KliO7tC1+UyUdT3bT8leIw3LsFuBOsGhD0pgd
	GbswPw2hOe6SJNwEgoSVCs8XDqmi0dV5mlWSKSPYI5LFxcddgs5yHo763TIUw9Ajkeyi0JMX2+J
	fro7wvnX9R00AGNg9JFCK3vve+byrmP/uxjUGtZXuMEyuRROUkhvug1m43yEoEWl1McYtZAtsVz
	3VTlWEhKc2YjfD9PS8OTwdbzHnNKLyEa4295u7vT6VljS3LD8PfJt7lRIh6/WbDMf94djCVmHeo
	p8WdD4pkGXglZCsqA=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3bbbb7dc4e1mr7959462a91.49.1798096841569; Wed, 23 Dec 2026
 23:20:41 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?7KGw7KSA7Z2s?= <amuro.june@gmail.com>
Date: Thu, 24 Dec 2026 16:20:30 +0900
X-Gm-Features: Aa3M54owwotWDoZF7J6RuvAotbnb-2Ww_vcYL4favnN-MeXEekMJIJ2poynVXcc
Message-ID: <CAGxXo9p99VDdFSBCk4iHC6g+vRAJ5msZu1zy9LSfQ9Vi2rZo5A@mail.gmail.com>
Subject: eventpoll: ~69% stress-epoll throughput drop on arm64 PREEMPT_RT
 after 0c43094f8cc9
To: "namcao@linutronix.de" <namcao@linutronix.de>
Cc: "linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>, 
	"linux-rt-users@vger.kernel.org" <linux-rt-users@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Nam,

We backported commit 0c43094f8cc9 ("eventpoll: Replace rwlock with
spinlock") to a vendor 6.6.65-rt47 kernel (PREEMPT_RT, arm64,
8x Cortex-A78C). It fixes a real problem for us: stalls caused by a
circular wait between ep->lock readers, a blocked writer and CFS
bandwidth throttling. They no longer reproduce with the patch.

However, stress-epoll shows a larger drop than the commit message
reports (-30% to -47% on 12 x86 CPUs, -4% to -11% on 4 riscv CPUs):

  threads   before    after    diff
        8     5338     1657    -69%
       16     5888     1708    -71%
       32     6110     1722    -72%
       64     5997     1668    -72%
      128     6018     1667    -72%
  (events/ms, average of 3 runs)

Both are debug builds, but the patched kernel is similarly slow
without the debug options (1753-1903 events/ms).

During the test only about 2 of the 8 CPUs are busy, and most producer
threads are in D state in ep_poll_callback(). So it looks like they
now mostly sleep on the rt_mutex-based ep->lock, while they used to
enter concurrently as readers. We have not tested mainline or a
!PREEMPT_RT kernel, so we cannot confirm that PREEMPT_RT is the cause.

We understand that this is a worst-case microbenchmark, and we are not
asking for a revert.

1. Were the numbers in the commit message measured with PREEMPT_RT? If
   not, is a drop of this size expected there?

2. Are there any plans or ideas to reduce ep->lock contention on
   PREEMPT_RT without bringing back the priority inversion?
   We tried commit 8fab552f0185 ("eventpoll: check the event mask
   before taking ep->lock"), but it did not help in our test.

We are happy to test patches or share more data.

Thanks,
Junhee
