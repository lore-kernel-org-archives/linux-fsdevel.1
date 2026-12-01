Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148543;
	b=VWTTmsRiaSiCGnxy9hfjU4ppdvPk+m02oRpVL68L7VvLHDdytA8uBLTEQgEBnKm3isJ2
	 RPOi1F1JKHs5BjcOkGrxD2uid+JZuuGgCHwRxWeYBJDj2YSuERX9uzPPU0e0FtlbdQ7o0
	 I/shceybh9VhoRFRUBTEl3qr+FXX1SaVgC7q3vazY24gjE8Nm8eAqeOc44OkeUw5eBHIF
	 /JLlbJwnIBkzyjjpx3BSa8exDj4wMn1noCBPgrjfMnoOtStyMT9k0UItQMfyet5cXoKY+
	 oUkgOg5gaz3QVAbEfxoZaiBCaN3lRIOJWO093wcsej/nHdbQcS0GLOSs1i4HdVV523Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PtY89v1qnhu8EXEYpBfIe7O7IaLC9ArF0Kl7SE7WDes=;
	b=QPx0PYwcMiWV/2EqLulOxjiv41wnrlWjjhJDCzN0oHq7751dEJz9xwGNhgVYrzYXJz27
	 sw7IbqMVXrqx3oLfr4Mf67uLrlBC39VP4120PnEMbk2/jAFS2zvvWCSEZ1mjf6wq4K5gZ
	 juvBC8PHr1xdB2DhfE7TJyWjFLU7vxoTlWES5A+fdBrCIHPWJwW1Nra5sgox/l2JPMne0
	 aKw+My0N/WbHg4KUKrqeYqjndzWw8wimMJ2iCxjJQcMOkWwD9DksShs/qguw3Abo+BekZ
	 QOCCyawBoCxdpYiDVPuyYpQQrr5sNDB90QvWDUd0QdNw8KDrxRybSG06B+O74h1qIDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBbJ199S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B890F606A686;
	Tue,  1 Dec 2026 18:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBbJ199S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3CC1F00929;
	Tue,  1 Dec 2026 18:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148543;
	bh=PtY89v1qnhu8EXEYpBfIe7O7IaLC9ArF0Kl7SE7WDes=;
	h=From:To:Cc:Subject:Date;
	b=cBbJ199SLWwZynI5M2xXoJBTLAAhYzDGwQK/zWr88/T3ZE8F05cO0vfv6HlfkKtIF
	 Y/2alnaEOoH24AblUcUQcp1paQTmreYjnTj6snKxKtxFkmjl6o1zUiwVWFwcq1duq7
	 omjjW0YUIvrqIVtSMi/kEQ049AoZvFxPZtv0t4szzGSbmzFFVLnz/Ek9L+5oglLxir
	 ArN2YiLRDax/1ZKWty7CEXxWUAjQM7qAFETJOZMyXDdbjRECIBfaDXlh+1dRrEbA6y
	 cR4mtF9lJRLyKKnSoxr8oalSW1TnGs5UR/sc3tfvO/yQfXrOqNNRr8DThFsB/KN9H+
	 GN8pj43GKuqKQ==
From: Sasha Levin <sashal@kernel.org>
To: Christian Brauner <brauner@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	llvm@lists.linux.dev
Subject: [PATCH] selftests/proc: avoid an ordered comparison of function pointers
Date: Tue,  1 Dec 2026 13:08:52 -0500
Message-ID: <20261201180855.740952-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

ASSERT_NE() finds out whether its arguments are signed with a relational
comparison on their type, which clang flags for function pointers:

  proc-remove-mapped.c:132:2: warning: ordered comparison of function pointers [-Wordered-compare-function-pointers]

Check the result of signal() with ASSERT_TRUE() instead.

Fixes: a50a01d799cd ("selftests/proc: check that a mapped entry can be removed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/proc/proc-remove-mapped.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/proc/proc-remove-mapped.c b/tools/testing/selftests/proc/proc-remove-mapped.c
index ea36fad6087c4..5fecf43ab0288 100644
--- a/tools/testing/selftests/proc/proc-remove-mapped.c
+++ b/tools/testing/selftests/proc/proc-remove-mapped.c
@@ -129,7 +129,7 @@ TEST_F(pci, remove_while_mapped)
 		SKIP(return, "mmap: %s", strerror(errno));
 
 	/* The BAR can be read while the device is there. */
-	ASSERT_NE(signal(SIGBUS, on_sigbus), SIG_ERR);
+	ASSERT_TRUE(signal(SIGBUS, on_sigbus) != SIG_ERR);
 	if (sigsetjmp(fault, 1) == 0) {
 		v = *p;
 	} else {
-- 
2.53.0

