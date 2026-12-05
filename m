Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796455505;
	b=EVIuX/x7UpqGvOyfYG81iSR15OMGbbkRYWnt3azSJWXDN0aQRqjTqVBGqFJsbGS+vFhf
	 kayJoYhOVd9fDmO2w++GiuVHn/3nrVCfY10Fnk3IJEUqbC0+fFsjXgOnz/vSd9Qaxw7+H
	 dfisjIljMHpwagmcjmGZfDK17E0xoYLNYlAJvWta2APfxghPchnBsfuDZ4fhD2Dl3qKip
	 GcxNwae/WAw71535Da/8xyybv6NetkzlrIrUPsek4x2fIZ64Te3UNS2RBY7Qw+Q4OtcMa
	 3JcZtm6T0kSi8j3RkhnGKfyWfig679J6UOa+dXXMaBfMMhrtVplCbzwIayBaG740BtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TGe60EYLo2pZ1Luou971viK5EVyVqXIPhrJ93HW0hGo=;
	b=vGebrWhae/UuoErFArlWhqHxNY5zr2UQHl1ZhDt7gYhmr1rTVSWle10GXju6iz15OLq/
	 GnGs0qGaaVFolFUmIPgniyVy6XwbuiaBMANCyKp+QHaDHyq7ejI/1vSR/R2pS5SempUSu
	 d1ITZrffjhewnGF3SWwNUpBymJU/oNgBzq+/OJvVYpomwANT5jakXsIRZjh/VEy8hytUO
	 6xv/l4seMeU/p0NyFWVVJJJ6uVix1tmDWaeu3Ii7KUGZfY0rQ+kAUu5tWKFwON47mTZ4V
	 BVAUn43AiiKPjjQtcZfvKNW5NgBhSv/ycmZ7PhZhlQF+dF66dcpipREoUVFWN6q7gdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4rVtw0F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D48F606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 07:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D48F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4rVtw0F
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-70bf1671c21so870069eaf.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 23:25:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796455504; cv=none;
        d=google.com; s=arc-20260327;
        b=FQyUF9Dsi9Lq/3VgtZ+IH4P1RZfkroSPYbTQZh7U7T89lpuhegMj3As5HDWKUdkq9d
         fb4ITVu+OGrmbGNWKfjwCs9AIIVHW2pYDb0dWzGGW2s4rWIj5WwVdd3sQJfkCt/Wsm5K
         DgZRm+Q9n5MYTwgI2C7whRPMzEYzU5xfwJRWVf5K6Le29FaCllOYlboeB9jnDlTzYR5b
         5GG+0V/iepF30SsI2+H1/zVxsJHypsqOEAa13ucMOAM2+vkz5F9XvNnhaEWY38vZiCiK
         /ePrbbuyXr/28ud3/VVwXfLhBsAem4D3SWIjtuf53iXftqXmWhWyX3cX0Y2Z/rZ8wU0+
         jFzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TGe60EYLo2pZ1Luou971viK5EVyVqXIPhrJ93HW0hGo=;
        fh=hJORtWwiXP+Hya4qJ+6Nk9D0WDeoghlc43CUOYSwQC8=;
        b=GEnIIlZ4XVllB5dIKKgmv8BWl7j6MhDTvRdAXdGDlRe++eHFPV7+aXXneYC6y71uD1
         C2HSrUAqNJFZ++g4DF+juRQLgYkYhyUNhSbUeYqdqr8sX6vV0Ty98FhSAYjLPcMTscAB
         Z2RDE1lyArbWRp0iySIHwkgNUaQG3k5UIXZczR6AXdsr+ChmO2ciYtjzESNNrHTtGsSx
         R5ojurg8IY3clse8GPAd3MrG5Pp8IeVRF4PNI3k+HgYCwxh3QwxNZhqVGNsYy/Cm0sPx
         lJDZPW/7N5zrKPk9kZHf71pqFoTesw01i3nfK3ltk2G96uUMMKWxoYMGDUgWO/PRONtO
         Ba7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455504; x=1797060304; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TGe60EYLo2pZ1Luou971viK5EVyVqXIPhrJ93HW0hGo=;
        b=z4rVtw0F8CIZN1iD+5oAoHphxOmGyKhuIMa2AEdFtnmmfiB3paxWB8dvmaznX/r/2l
         6lt85zGnwPaBaJjP3A3CmnGeUP3gcYNnHDDm7IuEFEnzoYMMqbysHPV9Cgmi/j/zxUtq
         CpRkzyI3FOhHJYPi4IazNZiH1Zw/AxINOF58xCZZND26dGLrThEruAR0clp4+Jgr0omW
         qBYfzUPrid8eqkp/KA/Bc9uQzouDVJpkBjP3fYOJmErl5+nwMxGmoUupoDgCY5EdJd8w
         jNy0VxL4ACdE5iCgXZG15D88VBNTJ40yR42qdFjgoo4QcggqkUy/ZCotEMcBHpjsUjsu
         g3Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455504; x=1797060304;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TGe60EYLo2pZ1Luou971viK5EVyVqXIPhrJ93HW0hGo=;
        b=FPCGuH0K9O4cpxYhpP0Xz3W8BAIeR2AvO+TMXKBeiiEqryexUMOsmHqsIeJGb4YUdE
         aWlC/JHG4qzdd+xquKHoEDfFflNX04EinkYxLABJItG8Een34/x02yx7wYLRJPIWj1B3
         QbQkf3Dg2i3u5tSkzweiQi18vTIApD1sSP+kAbpp68qBDqMh0+cCiAC3+m2a4dTuY6gq
         2FA76ydZb9cAfyeD2iJXtm+lAThTRwL/M1A6zwdo9XTfzaoCaTpBlddUNp3I8kf2ErQN
         lDW/E3a6UPS43UZGoCq+ODgnCE2KzUEaIjNS2K28EDef9+3/ZppfjllWtY0GP5yWDxqa
         M1KA==
X-Forwarded-Encrypted: i=1; AL+hErG4fSEnaMLRcDKlx6i+A3FZyjOElDiqKwucYNscIlN/fqcFod/6UhGtEhNAPRI0V/c6Aem8zuyWHB0B3T38@vger.kernel.org
X-Gm-Message-State: APuU4Z9gKCNNtWxg7V4IX/yB27hauS/fYgUUiqNxgK/GfLHHSVeWBIC3
	1mmFApvyJUuPrwSsa5j+lf7JFpAeAHrdv0sNt3tbXyXEPQJ0sGdUismnDUvfhLCvux7G79tI4ME
	hEUM1SJN4EqRJzpVXkkFDCQq+EF5fdag=
X-Gm-Gg: AZFdTZc+krUtQLt72Dv95mGZZEqa62aKC2NFnnwySSdzGFpBoqIo7IS3mTOsg00Nw3Z
	ARDWjQkU1nBdx6J2UK99xfIF5YBbvqxiCZl56+0hOo/mC8xBR5PJjExnvVXNQ4OJsN3/5ELunkR
	7ojjCB/g/e6XG3w59+zHmBhhqdCGAV24QNkYPKoR1eaY0g6gke9CHWqEdLzsZrExgMP+MbpGMae
	dWgtOvM0hPjWjaXtkYVc25aRLvOp6JOF4ZBIIWksZtAb+S+I5G7cZUHBWctw9bb5O4fraICaUZ9
	7IkO0SqEYQUxLVZUwXaMke1RhEUB8vX8A2AzNXcj/mfNYpve/zqeywcZXPmV9BhH4FW7Ve/YDWi
	CjYupHpaerCZL8I6kwkjsmiRERTYvZidP5g5Ic4I4n5mluiRucD57urR89w24rlJmSsiy9nT7YW
	eU9TA6NufejTPT1od45dFCcWP5vL5rMa7iTe9rUEWlFt++fl0PWocCGSuyQgG5DTP/tg0ocq/ij
	JxkGl9/TxzyUPn2lkvRqVgXjgLgwv0Iw3xp8KnIP5zmY3btWRqp+rTHHISacNdVrtyzvg==
X-Received: by 2002:a05:6820:f023:b0:716:d376:1676 with SMTP id
 006d021491bc7-71bf22e236bmr4037062eaf.87.1796455504327; Fri, 04 Dec 2026
 23:25:04 -0800 (PST)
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
Date: Sat, 5 Dec 2026 12:54:53 +0530
X-Gm-Features: Aa3M54rGPxPrnjfTCvcjS-9Yl6nStNFIXJuVMXOs_bg9-FhOe7UQLjSfC30v8JQ
Message-ID: <CAH7bVTsgAjmO9A+Y4k2hA54_0m5SD_NVB3G0+OW24YNOwWHoxg@mail.gmail.com>
Subject: [LSF/MM/BPF TOPIC] Known-failure lists: record x of N and configuration
To: lsf-pc@lists.linux-foundation.org
Cc: linux-block@vger.kernel.org, linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Known-failure lists in fstests and kdevops hold test names. Some entries
add a comment such as F:1/N. I propose a short topic on whether the
lists should record x of N runs, the configuration and the date, so a
reader can tell a deterministic failure from an intermittent one. LSF/MM
2022 discussed a planned rerun mode, exclude lists that depend on
kernel, configuration and device, and agreeing on configuration names,
and kdevops already writes per-configuration lists. I add a record
format and counts from the lists.

I counted 13,333 entries in 773 kdevops expunge files (main, 5 December
2026). The files are not independent: only 360 are unique by content,
and 6 of 80 kernel folders have any ratio. In this preliminary first
pass, 924 entries (6.9%) carry a ratio, all with numerator 1, and there
are 25 distinct denominators. The 101 groups with a ratio in 3 or more
configurations span those 6 kernels. A second script counted 776 files
and 13,442 entries.

These counts cannot show a configuration effect. No kdevops document I
looked at defines N, and I have not read the commit history, so a
denominator may mean runs done or the run on which the first failure
appeared, and the two readings give different expected spreads.

1. Would it help if the lists stated whether N counts runs done or the
   run of the first failure?
2. Should an intermittent entry record x of N, the configuration and the
   date?

I would lead a 10 to 15 minute short topic with one chart of the
denominators, or a hacking session. It concerns the Filesystems & VFS
track.
