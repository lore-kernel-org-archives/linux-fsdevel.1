Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199236;
	b=KsU13y/7K5toUO9rZRTfGc2lSTbETzIbHFMLeYLICVrsseNLYlyI3k29kl//pqE7JRld
	 3mN0m2Q4sf6Zw1OhYKwIkUbF2IpTXTKAzsdg1IAnGVXSJQuvtg68F6uD62Y68yYsusXH4
	 PLsFA8eQGMk1fCCP1zfBe3+htOr5yJsywrFaIMwETqYJ4LQ5um/HbxXohtVOtJ076Uabe
	 Xv9InbL9ECLVa4xF9AUqsT9JsbIo2QG9tZmOkvC8Sf2EtoJ9SH2Cm6kwfDhlW6P719XNq
	 PRcdqLbIpkBSQotlMdZHoTXYcnp54UvRPcqN/0dpmcXKNdKD+lD932hie0TORiHpWBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/bUXWF/Eq9CiLDv4ZoWik36VIHsWYJNVsaEA5xG2PmI=;
	b=L8kuvLRNkzSo2aQae+baR10Nyien+fnJlk4jaRpfsctZYXecm+FHIoiFdhuEGwBvpuqu
	 9FgxuL+y+df9uqOYU76HXMEVI6Mp1lgwOgVKffRo7cBFVnTQBsp76nHQoVvZu74y+xfac
	 /WydQAR2YXdzrdPjJmtzgmCnJsAl0EGv2p3kQF2lc8FsBElL1OgdJbPaQZ3QeAPJa2GPC
	 WSFdVardcYsuTby6cJqC1ZUQHL2EUwmuA3pt4kw/6lRl/CIpeZcyLwNwGWjO3y850ISEj
	 NCMF/qdQN/m6Dg7MlhwYzqXSfaW+50v1C+gmZv4oilGHHMjnC2CF76tK7dT3ahtf3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfj5hH0r;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADA3606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 08:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ADA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfj5hH0r
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso5025299a12.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 00:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199235; x=1796804035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bUXWF/Eq9CiLDv4ZoWik36VIHsWYJNVsaEA5xG2PmI=;
        b=wfj5hH0rICcLV81Pu51at03kzqEzoHPBvWPpH5dJnOgLT2gB4Y91SFpdJLaTEh5L2P
         zwxW9wLKGb7x443rstIRupJeVlV3aEGztCOc7Y/eSkzgZCL+IAnTeXroeV2rTmcYT9gw
         3Wie8qTidPnBlAdD7lWgjXYoNjc8+YkG3WW5wGRVL9cPIaR3XXWj/JmoGRPpxdsKyBvT
         8HBgxjN4k7bCDRtJFNsxURP45whGyeKoCbK6oNbACVgWZ/I9V3DbUkyOO4fGZfgSQoGE
         qePOEBr10LM+GCAnB8bg/SPwGDRlhe1RWGgaFkYHAWSodZd4VH4s+9l6PHuO3pnSzmhK
         mKOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199235; x=1796804035;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bUXWF/Eq9CiLDv4ZoWik36VIHsWYJNVsaEA5xG2PmI=;
        b=wb03hWDuP0ECgU2k0A0k0xU7wxO9Bo5XxHtF5PjBAIzM6ee/+A+fu/1WPLgmbb0ncE
         f0lYSdgOIjaubMV9T6fzmRA8gq6fZlphf8Oc3R/XYptun07CTrGeyS7E4M9Uu+hoMuGH
         wbPtkMI39DXkMfUnL+b7nNAiyzGzVmZtvVQEKcvFTyDcEiyMBixotYkVkclxss3BLarH
         9O2AR2Uh3lXGjyBRtaaGpxqr7Pjgm40L6vFaiGaPFsUba7WRkrM5lse6wjNuMMRBHcDo
         6pnooYPSaP01AypvEuoc4nfCXJX6O0ycB8zOs+VQNVasVxhJPqnMxsz4/nYybqrwY4+C
         i4cg==
X-Forwarded-Encrypted: i=1; AL+hErHFiovoKG7XLSSG8MqS6R5Tt+3G/XZUxCaru7n1V2n/GX9y7jTlXuwBoqjj2oj65WHuAXKzOE9gXk97dAfU@vger.kernel.org
X-Gm-Message-State: APuU4Z+20b12UVO9CmBTS/Qkb8bR7xqnPBZnNn/VQPA4WfVRR+RD8WNW
	SK6n+smsox+u8IGNcfYJ8H4bD9pjinfppT13vKCZZUbeUdrp9F/rBhgt
X-Gm-Gg: AZFdTZe8oFUFYE2zX49UiNqTgX0IMFoR+JrjZVvYcxduocONRN0Tfl8sjdUM1VfkGig
	4BDekIJinQd1DqoZvNeV569i3WSjpEMmgaqozADjaQEJQmzmXoHVN/ZI6p7VuL/6vbosUot5shL
	M+uQcXb3d9RAH6B1Mq2tXTomoKeixjGg1YJf5sMccDBPnqSHVMPqCNir2X6eRAmadEarTMfip2p
	J+R0Vs7ALYg6u0IvHdJL0aYUy/RdU+wd+DX0CtVke6mHSLqXgKssUWUSAyTwuQbyzhQdXVcR8K5
	gGcv5CthINDy116sUMOfs09uQ3HcxFzOtZQFzetdxKv8y+gdaJ27ZXisqQUHfrsGs5zsq5qF5ML
	VPtYy54lUZ0WAyqkfZ9/nyMez8E/8tMRsaeQj9p+H3OY6KLgjkePQvbF+tWioqVdZTUsjkU1eJm
	bG4hvnxUx9kROwnWh17RHlXMhrmZbV7VZhfUqreXVD01TugdxehYmlzWeQAKSss99cS0wCDNI7A
	3GoNdPQsUAk1sflxq+OlHvA/AlAlGrIebZECR+D3P/nhH5fC1f5DYTwZUlBEbDmi3GWVg8LGq6W
	F3CxFc9qeh4M8Pi0bLvFTRWY0ZYRh1P6fTxMSRwCDINCplqrj5Ak25n3FbwAmSlYj8LNDV7XL4+
	S8TDl9BpnAZJwQNB/0cdAOxd4P+F3+csaYg7o6Yv4edEV480Gj2IxWxS+kCrchY4RKmrFEUZh93
	WjFhGqNUpFlp5ExrwQ/Yf3dFBr5kAnsBZKcWY=
X-Received: by 2002:a17:90b:2416:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b4c66ce8f8mr20376204a91.50.1796199235330;
        Wed, 02 Dec 2026 00:13:55 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm29956405a91.11.2026.12.02.00.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:13:54 -0800 (PST)
From: Gabriel Changamire <gaberashawn@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Shuah Khan <shuah@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Changamire <gaberashawn@gmail.com>
Subject: [PATCH 0/2] seccomp: document and test Seccomp_filters in /proc/PID/status
Date: Wed,  2 Dec 2026 08:13:41 +0000
Message-ID: <20261202081343.9325-1-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Since v5.9, /proc/PID/status has reported the number of seccomp filters
attached to a task in a Seccomp_filters line. The field is missing from
Documentation/filesystems/proc.rst, and the seccomp selftests never
read /proc/PID/status, so neither the mode nor the filter count shown
there is tested.

Patch 1 documents the field. Patch 2 adds selftests covering the filter
count as filters are attached, its inheritance across fork(), and its
propagation to sibling threads with SECCOMP_FILTER_FLAG_TSYNC.

Kees, if it is convenient for you to take both through the seccomp
tree, that keeps them together; otherwise patch 1 can go through the
documentation tree on its own.

Testing: the new tests pass on a 6.12 kernel both from a process with no
seccomp filter and from inside a container whose runtime already applies
one, which is why the counts are checked against a baseline. I also
changed each expected value to a wrong one to confirm that every test
fails as it should. proc.rst parses with no new docutils warnings.

Gabriel Changamire (2):
  docs: proc: document Seccomp_filters in /proc/PID/status
  selftests/seccomp: test filter reporting in /proc/PID/status

 Documentation/filesystems/proc.rst            |   2 +
 tools/testing/selftests/seccomp/seccomp_bpf.c | 178 ++++++++++++++++++
 2 files changed, 180 insertions(+)

-- 
2.47.3

