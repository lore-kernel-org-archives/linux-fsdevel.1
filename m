Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796455405;
	b=xDgdaxop3AKjaqfnZgsbSvNMjApvjdLrp0A6m/5KMrITvJcJNhxTLt8fpnGJO4u9QsbW
	 WBueTwvvGr1almvMTBmnBBNrceTe5STPZFsJBJp2XQHXGyx4V27f95TQGn0JzB4POIpmr
	 cLwAdOQRJwlp47KBb4eLWFXTNqNSqZMJV64/p9ednw3k/flr95EZBimQVIfiAUxFL6KQw
	 obyO+te2oBOB3qELPLEG/cXA+JLioDZhZWlOEB8YIlZ6at13clKo3gJ5R7QLfibIQkP3O
	 BzZREy8mpQE0/TFNA8d9WMvtOgY1XZS1PjY3zdKzHP4DF5o/MeGxIvUV6Jy+0l9R6xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=GL7Sr1YZ0//rlKUC1aHTmeoYt8Z60W4t6Bm72yEkk0A=;
	b=Pm0g7ZRWj5h4KD5qrSV3wHMoCkb9YhRVLHmOMYq/b0G8HKQaThehFG8cUbL8aZmDbGzc
	 3xQw5/FIZTTe4OL9stmcqdB6/MZwRz5rpVZXeU6ZN9WfridipwbkqkF5esHvbLSIcWwi8
	 6bfF3EXNJBmeJY5M/aFSMH+V9thbmNjGC9tzKevBbn4KlNIQYmYJpoAUKpdF6sOc/vDkZ
	 lFLFbjoZF9m8unBRf2dhN6xGUsTMbGL5WNRpK02+nQss/ZGdMxjBj13ogjYiApyNGtacy
	 U18Z5bZ2GKgMXJX842FdHLT52+lyKbaLhdrRQYc7Wqvg9/MTTLWS06NOZHj4o0O1U0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e30t7xd+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B26606A330
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 07:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B26606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e30t7xd+
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-717080a2d50so1241076eaf.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 23:23:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796455404; cv=none;
        d=google.com; s=arc-20260327;
        b=j4E3zRjb7EEfWAa3pFbm9XKK0yIiIXeD3n0jBmFqqhqFQNMQqFibGUtJCCGZG79smS
         Y0KbpkF8UsuRTSCpqGQUtA0tLFhy2axNxeH1k+Ur2Q4ZZIca0DxQU9nFq939HKlIay/q
         1cDjouYoEp57Det/sxpN1n6eHX6fNQaUcjVWXDB9dPTuOor3OElVW0IRmO99AKSQ0OBR
         BLWTIV59Kj1Mhmu2gju2H1iiifDX+JPZQoemxYWizLOhY6dB9Aoz8vBBAxpB4ALvY2Y6
         CJavKY6WqZP6qEEbdxHvlNHyGy2DVgWzV+EwvoCh4s/w2DVyt0dXYg6ADXXSxdYeNUdV
         e63w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GL7Sr1YZ0//rlKUC1aHTmeoYt8Z60W4t6Bm72yEkk0A=;
        fh=e+vPgHzWiNNe9z44zBwGLRApI0sDxl8969xVnpMFuCo=;
        b=As+qfTD6FgpziEx0KhYModvbmgqNZFvuyctinKYFJyL/6+yuiGehTeNhZTGDNyPGhL
         H0voCMwBmazca1/iP1mU35cEsPgHNUEGpMO8kCNQCGAlGiH8FWa55+1WhRm0WgyaB7vL
         IxbMQMSp5K0whjg1fXCm6mkmdET79dGPhp4NeRTEzefFXX9qU0zyX9MU8B5ohRYs1Mr4
         HthEu2JsXVJ4rmmfami6LKz/kUgc/b3Rd7eppCEzbt92EpsR8rqOmcJuFDWVhWmadryp
         8sxm5WVszdIQGo0a2RqwIOBn10RfZ9IZ1H9ayuSMGTiwU7Q+F66jPofcKDkkbwuZ54RC
         D2mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455404; x=1797060204; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GL7Sr1YZ0//rlKUC1aHTmeoYt8Z60W4t6Bm72yEkk0A=;
        b=e30t7xd+nLAdv4ZHemF3WhkBGYmD3mWtNreN4NjT3ZR0oRBDKYcbQM7B2mZRUjwrFr
         8Pnl4QFnx4h+h8YFajC4gkIiik4a8Jav61e/NVY7ll+48bwZqm/BACYzZzz5CoKdVMCf
         nnqUb+ZUbxvpylmezET+53QCXX/yApkECFhmE4tceDOCw81CkbFw0PDKKz8AMSKlESGb
         4NklchYyK1V4izg5X+xT3lBBsCY2vOMUCDFfkP9H0G68L2wrjSH7k0EEW0+GJEVbEBuU
         xuXgN8lqJxtpNFX8ovLOfa5My+lVYEtLO/EU/ftZeuXFnjese5K8vRvDttThR3Udv6iV
         DNwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455404; x=1797060204;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GL7Sr1YZ0//rlKUC1aHTmeoYt8Z60W4t6Bm72yEkk0A=;
        b=dVL01brVz1FmPDvzU8xOXwK9y5RPeStxEywDoZdgY9wXRCOrBu7nngZmcKkpNQpT0n
         3k0PA9I+qdrX0tNVBotaW8owhqIn0vlagF0YllXHhHVwyEfuukVcvPDzWvmO3I4QvvXD
         jGxUVPE0DkP3MnJgQXh6uGvkPGF7JAxyAABDeS5F6SVEeXoTELfCevsANKerVyimuiXC
         OIb1hhVdo4/dH8jmwtl0QFb6gPMr6YcZfpFN6S0fuUwRXfftIGFxW7liOpnREUKDzvNt
         lgiBUdGrq57mJX047siHZYwraIN6IbehHA8ZVRChN2msIaqyaH5Z15siPEaDlVu2cQZF
         fNTA==
X-Gm-Message-State: APuU4Z9JPKw1zmz8/25wVLdjb2LeEe9lMmu3ynwdCvisQuaMUEdvwyZA
	Mxh9afJoN4hAHhD0in/7/S0u86fcX6XVpuVuve8u4ycSOJ0heVXEZ5IVKCknLQvhvIaCiniwd0S
	/OmHrh7t37r17nst9FJc+pZDRGSwVv87iVQ==
X-Gm-Gg: AZFdTZf0MsdqzY8OYK0aj82zbBP6akb6PF11FmyTIUx4V6eeksp5jA9Q64Q7vf/KrSr
	K6AMpstllMcd7v60NglU2zrCG3lP9vSPcJEkFjuY9cw+SkaW0uWSW66SSyyGHTTWzyJS07gCKYR
	lZTzDnvXLlAUGaYsf9WevGJez6xcGB0qpWmKqaOavXHEsKNTEHTJBWJWDNf5FQFrWvEC24Fpbim
	91J+Mf0eqz3bnS4B6OI3xoXk34q5Cp8PFXDlkkB2BO2FIeJopbu4cfCEmbGZlHSP8TPE+2Mncd6
	wS+380zTH1WQZlKXT0Qk1gaj72/4qJhFBK6gjDAfD2jbgfpnvMPalQzs/9IaCi1ddyLgkAz6MUU
	iUHMAY++ub2jano+k4We708ITWTnSL88UeP9jUZhh4DOwdDNd9ry5Yb/BFf9vqCv58t+6FlJCCk
	5MaPm2ZmOxPIjyd2l6iIfRrleAks4wnJIr0yAX8tTELCNEP3F4Fs8YrUmnlj3IhT8QcSHuoTOWv
	sMP3dBeUGOvU5//pr9r1HeokOXXM3w1KczR5V5trUDFSm3vvHXby/ohwZl4WzG9PCZ0Ag==
X-Received: by 2002:a05:6820:a293:20b0:71a:cf71:eac8 with SMTP id
 006d021491bc7-71bf207cdcamr2901328eaf.57.1796455404378; Fri, 04 Dec 2026
 23:23:24 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Akash Kumar <meakash7902@gmail.com>
Date: Sat, 5 Dec 2026 12:53:13 +0530
X-Gm-Features: Aa3M54q0ixseKl4wrFR5oUh5J476gFArxyaPBmocYjyl9G5wm_gh26UU484n3hA
Message-ID: <CAH7bVTtP2sMvMZdBU27i1TXe5BUq0_5i6zymK919tLP=QfEevg@mail.gmail.com>
Subject: [LSF/MM/BPF TOPIC] Orphan MAINTAINERS entries: what happened to them
To: lsf-pc@lists.linux-foundation.org
Cc: linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A MAINTAINERS entry marked Orphan has no current maintainer. I ask the
filesystem and storage maintainers what such an entry should trigger: a
check on who uses the code, a review date, or nothing.

LWN's article "Unmaintained filesystems as a threat vector" (28 July
2023) covers the risk. I add a comparison with entries that were
Maintained at v3.0.

I took the 921 entries with a status line in the v3.0 MAINTAINERS file
and looked each up in master by title and F: paths. This is a
preliminary first pass over all subsystems, not only filesystems and
storage. Of 37 Orphan entries, 18 are gone, 3 changed title, 8 remain
Orphan, 6 became Maintained and 2 Odd Fixes. Of 642 Maintained entries,
147 (23%) are gone. The odds ratio is 3.2 (Fisher exact p=0.001) when
the 73 Maintained entries that changed title count as not gone, and 2.4
(p=0.015) when 35 entries with no F: paths count as gone. A second
parser counted 19 and 144 gone, an odds ratio of 3.65. Master as of
early December 2026 stands in for the current release candidate, whose
tag I could not fetch.

The data cannot separate lost maintainers from lost users. The one
removal commit I read (EFS, 2026) cites an obsolete OS and the
maintenance burden together, so falling use may explain part of the gap.
I have not labelled removal reasons, some gone calls are probably
renames or moves, and the control is not matched by subsystem or age. I
did not run v4.0 to v6.0, so I have no timing from the Orphan tag to
removal.

1. Should an Orphan entry for a filesystem or storage driver prompt a
   question on the list about who uses it?
2. Would it help if an Orphan entry carried a review date, after which
   maintainers re-check it?
3. Of the removals you know, which followed lost users and which
   followed lost maintainers?

I ask for about 10 minutes of data, then discussion, for the Filesystems
& VFS and Storage tracks.
