Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199252;
	b=UVAWH+Ax3GVoCUhg8Klp2Hf1g86I4b2LGuE0koLSRV0VBCInh71H/MCy5da1m+vvS97Q
	 Jg+ihzBaJvzMEJdiE++zMnxGSbGp/pv9WBm/3HFj0JRYjoDpe0GlxW2kLhmU4aw2TfURA
	 73P1pDPPs4uWplBtpq9L2IkeOKLILmRcUP05ugwJ2oieNxUUuzgW4f9dtvbPTHoBCJkLf
	 h5+k4qcsK3s8q/8PdBDNniYeH5MWbcX62S6dQXjeuQ+/9cW2V8J6hYLzIS2wR8Jk0onKQ
	 WyLFJloFsL6SB/62CDMeIV0EHshGHBsH54Xcgi5TtB4Ks32h2NWqzehY4qTuWdORh1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vRV7ZG51lA6iA/YBE5uFRZfuZBFJi0NKD1mjlcQaeF8=;
	b=15jLDAVpAZT1TCcM36jaHbta76TwtwhDgmnoNH+ktxveXqz1erDaocJKFr7L/S46ljLF
	 c9DSL3HtC7JvcLA//6Hy1uOQBhLgsEuGgEtPdXA1V3aQFrFp3Vzb6g2mB3bnNf+P2ONyT
	 r5mCKPcEaQWw+WcZisWPUWkw6fKEcw67NFO0CGI/EKUABBlcHBco3RZycvpabE9E3dcLt
	 YdReZS8DCPq53/uKO1lQyX15fgG18U1ww+C65Vd1qoO4nRHs3idiGLKQRlVLLy9GCgqxD
	 PcJqgaTu/kN420AjyISOyNKBFFMJmWwlhCH7+CMyALHCSCHz2fLjcAnt3V8PjPDoBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltSmKCgT;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45474606A327
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45474606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltSmKCgT
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso2049819a91.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199251; x=1796804051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vRV7ZG51lA6iA/YBE5uFRZfuZBFJi0NKD1mjlcQaeF8=;
        b=ltSmKCgTq1ua9NmxqycRE9jD7L6RigQ6ZIZRiiREIHDO9OHTzbnD/tUA5hj/1yaPsy
         h0+AMQMenddG0jr6XNXHAQq0De/9KvDFypMYYRH93GkxDGzPdKWQ9iohiCN0s1QdVtwA
         Drn7d3GaGrF3lUJo0szcf8nsHgucK2XrhSvD+NphybOclsC64NNalnm2Taiy5dU62yKU
         RbtyaAYNF/qa1DxO3uRgQ3DK5uU/l0tNlVJ8/fZbDsHn4z/YNAwFz4LiqJQqnLkVmgMW
         1+AroPdBVjfdXstqt3fuzfw/YuNtpTqi5mZGLxrRAy3ovjc6W5xkjfVytqD4oRasbXlT
         /Rrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199251; x=1796804051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vRV7ZG51lA6iA/YBE5uFRZfuZBFJi0NKD1mjlcQaeF8=;
        b=C3AiExXJe0VF10BJd+FMpdHJZjy+8xoq3bJoJQnXdTU7ODT+B76pMBTYuNDrYWBPvc
         1yb76CPDchr8Re7IQXAdj+PaM9pTuGGFZFtbGE9e44qHF1hIyT9IGy5ZoavXS5mBDKCt
         1XigsQ8H7G8tYGd1b1kO8rU2xXuP7gPGM09hp8RoN3Ho89DkMa/tQ5q6vQxLVi5CSEQf
         rjnWoWntE2WpCoz9L79j1nbfKI0RBeE3Z7he/c6424HwWRXAbrL2I42ukQBbBctJ+2QL
         wB1a9yD33pf6f+eHTVMg55IGcJThhQNDAnH+1OUdV4nMDk8mLNIXmHJWqKByToxjV5LO
         2hUA==
X-Forwarded-Encrypted: i=1; AL+hErG4U96gQnjrBEaiicQmiwvJDVtlKYraek7aYL4Rb68l94/Ro+128vP/mI9WCnF7aCvY0D5Dos2VmUVxf0sR@vger.kernel.org
X-Gm-Message-State: APuU4Z/Gh/WNcEl49xm+MbZXwiYyNbQLD68H9jkJhbk+FV8GsT5gTQUP
	LXFaYqHhu/Z0vsfQvLYTFy1RYtsD5JlGpDW780Qi86RSrsz7p7WC0VEv
X-Gm-Gg: AZFdTZclnGExlGGNe6h/BLBMLS3WNGLwpP3qMQaoLhAtjRi7m4fbCPc6Bfyniu2hipv
	9kcStRX0br6rvXoeoPYnEc/X4H5FFreXyWd+4iJMdyRE2qK9blQPqW1KZV6mcQ1CKl2jsk4yfJv
	UwRv53iff07xCMdDG46TT1JkIuF1XmmS6fMmWPGLWxGUFgfxMRb1S9FskIkRzaCXzoktiJpCSAb
	wsgeUJecFTdKNjfNHInUVYjyILe3ffBeAbKp2oYqYQEeayeepCWTPY7uYVmQhVh64ZIIL4/kgAN
	C/ifwskDt+PwydNhGGLTaja2sgSjgyh/xpYA4X779zUhZFFiPD/sUNQuE1AtNHqnRn5i4fA2fg1
	L37gboRXVLHzeF7r09fgyRhNMdTeeXdY7y0wcHmQRbUukxKjtl/gaojMHbLPzLtO7YDbprgwSDp
	LGVYwzvhvKXyLWbKnuN3r7bap+Em57DdEwMQRGWC7GJ0wGtc5072MBaesRvW0NmYoQ3o1yFuloA
	5eRd6eBYtOKYdixK8OU5X9nmj9ixy+rkobT2NbI+lNUAWXMA1jodfUrq9tCbqDDMbbmc2dTQKP/
	V9iwZwglcoZSvWeXREXxzjG736r42dVdK5n4tXIEAFkn8c7WOFSN/+kyMfiPCUv/y1z5gxbM+BC
	/k5bMY6KnsnGYkwBoQzuU+3c4bIx7KM+ArbL++wiFd2RrIUQ3xS/NcrQa4xPHy8OOaWczcYJpF/
	adaUkLK7UHFqpBTmgA0joVH9yu51hcUome70A=
X-Received: by 2002:a17:90b:3e81:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b41c977019mr35150257a91.56.1796199251259;
        Wed, 02 Dec 2026 00:14:11 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm29956405a91.11.2026.12.02.00.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:14:10 -0800 (PST)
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
Subject: [PATCH 1/2] docs: proc: document Seccomp_filters in /proc/PID/status
Date: Wed,  2 Dec 2026 08:13:42 +0000
Message-ID: <20261202081343.9325-2-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202081343.9325-1-gaberashawn@gmail.com>
References: <20261202081343.9325-1-gaberashawn@gmail.com>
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

Commit c818c03b661c ("seccomp: Report number of loaded filters in
/proc/$pid/status") added a Seccomp_filters line to /proc/PID/status
in v5.9, but the field was never added to the documentation.

Add it to the example output and to Table 1-2, next to the existing
Seccomp entry.

Signed-off-by: Gabriel Changamire <gaberashawn@gmail.com>
---
 Documentation/filesystems/proc.rst | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..36a59f38e1c8 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -202,6 +202,7 @@ read the file /proc/PID/status::
   CapAmb: 0000000000000000
   NoNewPrivs:     0
   Seccomp:        0
+  Seccomp_filters:        0
   Speculation_Store_Bypass:       thread vulnerable
   SpeculationIndirectBranch:      conditional enabled
   voluntary_ctxt_switches:        0
@@ -288,6 +289,7 @@ It's slow but very precise.
  CapAmb                      bitmap of ambient capabilities
  NoNewPrivs                  no_new_privs, like prctl(PR_GET_NO_NEW_PRIV, ...)
  Seccomp                     seccomp mode, like prctl(PR_GET_SECCOMP, ...)
+ Seccomp_filters             number of seccomp filters attached to the task
  Speculation_Store_Bypass    speculative store bypass mitigation status
  SpeculationIndirectBranch   indirect branch speculation mode
  Cpus_allowed                mask of CPUs on which this process may run
-- 
2.47.3

