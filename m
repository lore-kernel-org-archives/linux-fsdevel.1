Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851940;
	b=wzVF1yoazPoICuChkDc4+Kv3uFjWEkWm0ZSGKhxEJJ8bJdex6nenEVb6dpapjxyc03i+
	 KRk4W6olHkNDhM8tnXhMHJXVgwmB2/GNqVrgkh59mYv/Bub1P8Dw3jHd5RO0bMYT+16Is
	 UTJWYghQmmGbRdjDXM+YdeVI6D8EWtGrGf4TGoiYCjW6fDU79ZsYV/67USry9rh9rGNH8
	 m8Lbqh7yXWhN0K5VPhfScll1oyVny2KDbcQuN60Tuhl/KeDnjFuaiWfL+J7K6Prri1cRc
	 rCgZ3iIVfYBnfK9c2XowDYQToo7yXuB2G2hzxRisQ7j0AvI4c2qt8p6lAAehnsOhMqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9EilvCFTbSztlJD3wieRXPsKfesbzWbGzae+3nE1xEY=;
	b=zBhCYjLgS6eHQnZXoO1BXzW7ZhsxPgzaK7toKzzHNuV39u2TseeykIjArXgNX3xnM80q
	 7mFEa1A3LHtyYLmNRC2P4s5z3I0hrYnanoKtxQwLocQTB6KmvznbeiDv1CsaXdDrN35RP
	 K/d8Rn2Y0pHRl+VrNbFQkv2PuJhsTE9VUogJIkMQxGDqQ1SX2qlELKhxyLOjM6BXLkxze
	 jGyYPJZFXPkAcrN0QRh47U7V53zPlvFjrJBh7s0dF8kFlYbElgZRH12k+A0zxW3WafHLX
	 TvX6+2eGJB7ye3i6VwFxw9lhZcXQODA4OPoyEiqhNYscqmWtYVhIvDcQVEYr3B6QT5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVYtwewM;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5746606A683
	for <linux-fsdevel@vger.kernel.org>; Sat,  2 Jan 2027 01:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5746606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVYtwewM
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso8662923c88.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 17:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798851939; x=1799456739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EilvCFTbSztlJD3wieRXPsKfesbzWbGzae+3nE1xEY=;
        b=hVYtwewM1LX9AGh5XXr7ZH60qiY0ahvKbntGtnQiv9IJYMzTwkTFWExNyWb2QQcfRb
         CBba07qxEVmn/nWlacgWPHlJ2hXyEaszzEfH/3cjksWChIW5G4SWUiMBnktSXxSm0X/3
         hZqxuxsuwJkgIhduwN6i05x/YyYfI+n4Na4010vDnYKjLsPNjRpHaTgGZJHMB4zFHRyi
         hZNEAiwfDRFZ5xTpvuHEtUhQ14jYJ0JyXANMO3A+w8liG5RHlwXLqihGryc5vSn8NyhU
         3dBrFu8sydKN5wzd5Tuak8t0KtitxF7D0tGGvpZlXHQ2GODovwdbDsxX1RUGgKjvnFW9
         ojPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798851939; x=1799456739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EilvCFTbSztlJD3wieRXPsKfesbzWbGzae+3nE1xEY=;
        b=gIxAJm07QlPWjXzrF+1+Jjyma36t2oa9/mdvhMEUGGLxVKbQsWlrrfA4u58FT7cPjh
         CzATo5l13etHkwfPzhID58ZiiOG6Xf53SHttzs8LWTGfaRqhfwYdkJU0WB66AhYISgJY
         qt1stxEnligFwtSIHzkDortZ0c7mQjskMH1X5WFz902IbuTgtAdYxZQxWnQuI5Srz8mI
         uhAUcSl+elRcfP6ZlX4K1KfDH32GRcG7nWwKuV16SRPJ6NbeKDVu6qPAq5CrO6mvpGXc
         YbJi+KnzWVIGVmeVtqnC9klcp9nuLRg4HST7uit3f/1Q/F6IaE80dWO76PCe0KlLtxpz
         HCqg==
X-Forwarded-Encrypted: i=1; AL+hErH7E5gVLiElsfhW0JOtTfqJRWxVExVWaGqoHrUwH7ipOhh6lmoAlUXmo/AOTeVVjWv517yyH/fvgR5slIEr@vger.kernel.org
X-Gm-Message-State: AB4q+uH3iFsvuCXhdmtKhRSVh8nh83xLS8Jjq/U27XYIqgYfxX/ZOiL5
	zKOSx59UEkxDgE8DPi0Xqj1uZ0qp2Wfy9GmU0iuVeRGjIAevdLKih8Rq
X-Gm-Gg: AZFdTZdv6QNsL86va2zoA1BZnMWdkDbBWKkscEUNKcY6cBWk6p5qSfJe6UwIC7Ednb8
	ok2G5UM9fHG8F9l6HGARpBIzMvLeI4BHK5BTatGUqoVv6iWI3FyKkdhqZMG1+zmG8iICLyR+K1a
	ECjBiasozV9tgkBqXW+WfbY6YlbqODNsbDyOm9q0sPzkCGZ8j5esQxnYz/G8HKEvOT2uwEoLfoM
	CYjLfbOufAHRjCPkhcUoPPf+2coM6b6cvyOchNr4ygfE4m914N7P7yDz5XTPI7dHPdyn4XnSVHB
	7o26yR0TThB3FB+xVa0qnPTFYrzUZSID3R5OtC2pQGzvR87hRT3sfa5jC9RkDpAXCUIroQKtO0f
	g3ggSBPTr8B9sq+onZN09sf2EliOMPGkw2wocLK+r67cK/fV2dTfHXDx3hBkVo710a+RcgOqoOd
	AX8KpQJLoKI2E2Yq98rbmJLFjSVvvXUsu5K57IM2S4V2okUL9Rz/F/QM1Sk4trgkQOzSVTavSsA
	eRm0YVL0NqVHAZn6yG/k++XzUNhMiTizZuoJb7balaxoJnb8jltpkmsXkbmWoFbPrcykSNSyiV6
	bnPO9tNmYIPYWR/uj10ua4nhRYriAlv/XJyAfrzqBhOmGrgU/PDJU7qW9UqVFgr+iPQPB64XkqV
	E3AJM9WyvUS7G6f1wnFXebRfTl0ZzxQ9mcoObWM9pCkOWV+DbY1WxvFe6GWxOxrMya2XpsL5BBe
	UCxYH+xgIGyLK7wSDWgArHJ7B53TUFtguqZ4EqYTF9Nl9fvhRpYbQ1JMGM6+f6IktNqDk8XEU6H
	rJ7oQtbmPRErkSQtKcKF0n9sC/kEpfqNK81pxOKXo3Mct9bAE4d+fbOAuNorCUswA5OVjLMMIcj
	Zt/xqhW3agTOtpkYPSSLsKN66w==
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr35213208c88.6.1798851938775;
        Fri, 01 Jan 2027 17:05:38 -0800 (PST)
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm118108199c88.13.2027.01.01.17.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:05:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: shuah@kernel.org,
	skhan@linuxfoundation.org,
	brauner@kernel.org
Cc: linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/coredump: add settings file with a longer timeout
Date: Fri,  1 Jan 2027 17:05:36 -0800
Message-ID: <20270102010536.3919683-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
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

The coredump selftests have no settings file, so the kselftest runner
stops each of them after its default of 45 seconds. That is plenty on an
idle machine, but coredump_socket_test and coredump_socket_protocol_test
stream the core of a process with 128 threads several times, and are
stopped while they still make progress when CPU time is scarce:

  not ok 1 selftests: coredump: coredump_socket_protocol_test # TIMEOUT 45 seconds

Run times in a 4 CPU x86_64 KVM guest, with busy loops on the host
competing for the same CPUs:

  busy loops per CPU    socket_test    socket_protocol_test
                   0             3s                      8s
                   2             9s                     31s
                   8            28s                    102s
                  16            49s                    181s

All test cases pass when they are given enough time. Raise the timeout
to 300 seconds.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 tools/testing/selftests/coredump/settings | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tools/testing/selftests/coredump/settings

diff --git a/tools/testing/selftests/coredump/settings b/tools/testing/selftests/coredump/settings
new file mode 100644
index 0000000..694d707
--- /dev/null
+++ b/tools/testing/selftests/coredump/settings
@@ -0,0 +1 @@
+timeout=300
