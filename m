Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107116;
	b=RBFZBPnu79jd09ts6hcbD5iUw2/Liw51EkLmvATMnbX8HtoedD+XeobCZRz+LDAbv2VX
	 BQL2rM+INK3PDnAEnEfrN0De1hgIW6YQq1IuqmbQPTFkIzr+b+hbR72hAm6uxRhQeWNFl
	 B7zJxVASv90Dd+RelpFFqitN4wkU4x+wXOjjpgb1PebFABMY+6I/Cl4hw5Nl+eiJ/4Xam
	 eEz0IoFJgaKA6klTC+juZ+onIwU3nZiYKo4bhySxT+BhZbGkQNBbXtkQ0DvHevlUDBVc8
	 +3mTNIOmk8LfJw7dCxmLkEAPLnvnGRbbY0pH+VtfTFG0oSoUOEy6F4tvW0ZNoaYTQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XWXWPhaFQxRP6oyaVgBA+BOpE67+hXVzIZVEEPLm5+o=;
	b=wvEo9FmIx+eYA9021WjwdaGYeEsbvPgZ748Ke4k7tixGENlwBw7y9hwhgsN5weB6tl8j
	 SEppHCB7g4uUO71fmhTIuG03A2qhuqQHAuC5xZOy4DarDGBvM9NEKcPrys4sbR/zlcygt
	 nwUXVMVWYAuTfiJEg5J+BgfaWAU4vVGtNihOiNySm7dLDU/VLqriU7d5aqvxuz9I5XBne
	 5ZVJxLf/2PUeOV5UswN9C5ztrQDheSHJ93QUA0U+yVKQ07NYQ46c7DMcWaaG9R7LkoeRt
	 urSwbgGFrBfhMBnD6GTUVjN8In2V9K+Rjb0QBhL/ApkvOONrZZZzCRIcxmL2triQ/wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2zVTKOi;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCC2606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 10:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2zVTKOi
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1780608c88.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 02:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107115; x=1798711915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWXWPhaFQxRP6oyaVgBA+BOpE67+hXVzIZVEEPLm5+o=;
        b=A2zVTKOiazaTp4CIDT4oHYQqrR/9uFZexcEwiRGSRBQw50P0qb6jFNwwQQ+Y2anbPW
         Xn4HPwP0i6eE/5rEWHDRgKCCx7XuYI1AGfTue44XunxSNtObT0mxkNqmLHl79vfV64H6
         X4Q8HfSUXRtXT03BZ4mMhSQdhTW67jHq0HytNuJejpbAL3qtSqdPrxXxXfeRe3YCNTTX
         +6Pdhg3TCMeZdWx9EywjzQ6Is4InV3O7VMkb1eELLWnOTAgVOA/4Vjy5R9Qw5hP1+oAz
         +JYZ04PmqRBFi6x7bCKGPQ0661GrXMkfl2czOeyFIbKxTxi2Ox/cFtdadt+6Zawt07E0
         2fkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107115; x=1798711915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWXWPhaFQxRP6oyaVgBA+BOpE67+hXVzIZVEEPLm5+o=;
        b=NCW54EUFf/r+xHh8bg1g/OoWXTU7VrEtRE0XD5TOQVuuMjC6zkyKLACauaS/AxZhlG
         mj82ybvGith8xnUTZx2OXNeko3BnQGH4QV86IkQkaaD16PFmkJIutqAcvLVS/jBgUyLf
         w3CXWGhUBfCLYl7F4B9U0PghPgCcMlxgmfrcEcb+rAblGAqLDLblAus/1Ed15+y4jDdv
         0OBOiDInLbMh3NPYdIbW3xddnD94Jo8fe04dk0CCftzAQkfQDmmTtuvD7hCgI8SZ686d
         RGiptX02qFyrVgGeloBKPJRxcPb9keeRt4q/WHo0ECx/8EBIQdczzNdG0MwceTJh3dKP
         kNMg==
X-Forwarded-Encrypted: i=1; AL+hErGPdtgd1a29n+Jh5ddhEH7VKqPILSf7jsEkwsq9GjsYUvZjmVGxA8IlUKaZx2sy1TUYm7CugXmV3VTGqf/P@vger.kernel.org
X-Gm-Message-State: AB4q+uHE1ayDJgK5j9YpuXQ3p+NN6saiizPYDE1GkB3+pM7vdT88OdF2
	8JOSP4UXqxBgXA9F0a1DgVpdbmvqIS375Rf+O7f97yS4Zh6CmhTy5EIg
X-Gm-Gg: AZFdTZfGONoLj4FgNTYw2vPBOJ9QK8XQKrZ32CzvNiGPqhH8w86rSjtDJOPiVmuGcJe
	S+XE4tS9g3Cd5CgdOof+dO1aLN7zDISsLptPjrjdHo8C6XGg+J4+HFGcQDal2Sn9A86uoPypXSW
	1Yd6xjL/8JBdITG4ho+tOk5UCwuEGfWzcdxEaks73Ou9XDmypM5st1ddRMcSqZPC1ye5ECOcs/1
	7oSe6bsTnJZueGxhkYaebJjbgd4HtFH3zW/hHoQRpWGEyBvZ8uXgDTMDZ7RoCm8QjgTbivOq1ri
	/FGk2P4cVz74JoY7cN5gqqyHoqBZOule+/khvm67ULl16R7mA2QhmqoaBVuyexb7h/JXxF/1maH
	kJjfyY+xtw12TdpyNcjinc1yRi1hsA5PN6/D9fod8s7hNmPKQK87ZY8i8O1j8YiLRoAh+Qw3NTm
	Zs9t3aQodmiUcwEVXiSb74v/Lw1B78cMmMojbsXixF4vkC+RpARJRTXY1W+sIbaOOKaUXe1P4Yi
	EB+k+iY3HvPOhFzCr3bdI6E3TNk7smmqKKPJX4Qnr6EybLQpR42r4+898OQBDzNkj8WZKI5Rd8C
	+VgrTCrchN+QuJTVPP0MO2SXPZ9EJKZDg7onYddpkH1S55eMl1K+n0/VJUDKCNNl0WdZ+5u1PD2
	oG7hPI7X3z0w=
X-Received: by 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1c9b8187e34mr7875816c88.12.1798107115165;
        Thu, 24 Dec 2026 02:11:55 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm38260543c88.4.2026.12.24.02.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:11:54 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: shuah@kernel.org
Cc: linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] selftests/epoll: Check nested wakeups on EPOLLONESHOT rearm
Date: Thu, 24 Dec 2026 10:11:51 +0000
Message-ID: <20261224101151.744981-1-xqjun0315@gmail.com>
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

When EPOLL_CTL_MOD rearms a one-shot watch on a readable file,
ep_modify() has to notify any epoll instance watching the inner
epoll as well as make the file available to the inner waiter.

Watch a pipe with EPOLLONESHOT and monitor the inner epoll with
EPOLLET so the outer watch is not continually requeued. Consume the
first notification at both levels but leave the byte in the pipe.
Check that both levels become idle and rearming the inner watch
produces a new notification at both levels without another write.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
 .../filesystems/epoll/epoll_wakeup_test.c     | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/tools/testing/selftests/filesystems/epoll/epoll_wakeup_test.c b/tools/testing/selftests/filesystems/epoll/epoll_wakeup_test.c
index b4dcbcd79..d453fd4b6 100644
--- a/tools/testing/selftests/filesystems/epoll/epoll_wakeup_test.c
+++ b/tools/testing/selftests/filesystems/epoll/epoll_wakeup_test.c
@@ -3573,4 +3573,37 @@ TEST(epoll66)
 	close(efd);
 }
 
+/* Rearming a still-readable one-shot watch must notify the outer epoll. */
+TEST(epoll67)
+{
+	struct epoll_event watch = { .events = EPOLLIN | EPOLLONESHOT };
+	struct epoll_event event = { .events = EPOLLIN | EPOLLET };
+	int inner, outer, pfd[2];
+
+	ASSERT_EQ(pipe(pfd), 0);
+	inner = epoll_create1(0);
+	ASSERT_GE(inner, 0);
+	outer = epoll_create1(0);
+	ASSERT_GE(outer, 0);
+	ASSERT_EQ(epoll_ctl(inner, EPOLL_CTL_ADD, pfd[0], &watch), 0);
+	ASSERT_EQ(epoll_ctl(outer, EPOLL_CTL_ADD, inner, &event), 0);
+
+	ASSERT_EQ(write(pfd[1], "x", 1), 1);
+	ASSERT_EQ(epoll_wait(outer, &event, 1, 0), 1);
+	ASSERT_EQ(epoll_wait(inner, &event, 1, 0), 1);
+	ASSERT_EQ(epoll_wait(inner, &event, 1, 0), 0);
+	ASSERT_EQ(epoll_wait(outer, &event, 1, 0), 0);
+
+	/* Leave the byte in the pipe: only EPOLL_CTL_MOD can wake outer. */
+	ASSERT_EQ(epoll_ctl(inner, EPOLL_CTL_MOD, pfd[0], &watch), 0);
+	EXPECT_EQ(epoll_wait(outer, &event, 1, 0), 1);
+	EXPECT_EQ(epoll_wait(inner, &event, 1, 0), 1);
+	EXPECT_EQ(epoll_wait(inner, &event, 1, 0), 0);
+
+	close(outer);
+	close(inner);
+	close(pfd[0]);
+	close(pfd[1]);
+}
+
 TEST_HARNESS_MAIN
-- 
2.47.3

