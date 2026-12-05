Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468164;
	b=ihIFDSfmTiMM3Eo+vKkXBu4jj7uCDDoRFId0tQs7lCDtnPpurDTcwSj8qFMeDQgH6Vii
	 1WxjfVy/Gt1lYxGLvjjQDa8EKeIlxWVDmnpF2IM7ABzS5yzzo9+Q1QcVyKAjf0knV3YDK
	 E3yR9ayGM0i5lURTVnDTUfyAtxrkdcUn2YKdaeqyrFcgLbuSNj6agXyE4o6Te5c0UdJfL
	 w0yWTs+7sukBYjnhg2g8MyY4ptL3xikufJs10lLwmknnc1QIBw3igrO21tlgVuziY1YCB
	 ye3/UwBhxBtvYGrSDO0rSOPYJ0pJsrx8AXVkSEvdif+bCa5H3sOfLGc+fHlJDUMM9xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
	b=ZORX0N19HRsKS6PjG705fIhmsAK7Rol7QMNYFu1o0HRYlvHKh5nE+Xjd2LNzBwfJSChL
	 3ddvzNOdpzv3eJ7aqx7fm831nAU/tqLBfI3Nllv+C4uGB4yeCvhhMD5P3H4i2FHHRZqvm
	 3WlNIYqlSJipQKqRF3J7lQdjyuzaYAJqsXM3VCED+0MUb1H9yzyGM/pbwFwqJuxl8qX2x
	 ECE06KLBCIkd6CZAV+Nvm3k8QTzzAQa8xfOX2gTK7KqIC+QEwKfGIEqqPe3pv+EqKkglh
	 Fp+YX7RxJUwvu9QojTO6HDWv9j8HshkOJzpvmsuhshyxwzIcZx78MQVqrWbtVNJEbDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pujTyF9+;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9FA606A33C
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 10:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9FA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pujTyF9+
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387504e1934so1934230eec.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 02:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468163; x=1797072963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=pujTyF9+6z2iYzfzI7ryNiEd26GEFls7PLaHm3Mdt8gTb+VtDlYa2DlkPmBYJB7l0Y
         fuo9nVOM87IxylOz5/aSQ8G3IfL6lwP7HpZwq+LhyXbQ1eiillFw7pkLlJJ19KwRlZ1V
         9QcIzevNYEdBVMQDOaV3WkupnjP5SMwcjHPbpaEWZXNcx+dAHh9kyHv7EP2NZ9MWWIvf
         sAYoe7sFN61hrA4vzAUCcpEni1uig/ZqpkTqV95izF2aiCZBwpaAGZPuz1x/y4BduDoQ
         Y9A6Az5mT8rQXuZnvyd4ebSukf25syQaYRSb8RhSzyeAe+on+VXXa5XKzcacoL7WMfBZ
         cWaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468163; x=1797072963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=kvZL6Ai8O0UwpkdJcpVpWWTMuFrpBlGVYd4LAdaAD2t8H24we4SDIox6RZX/ZY+G/j
         cFHl0/AJYTPeVtjJZcuS6jR5wYzwgPR3RSUDo7XmG2yQ9XuD1giq+t0kwBNgDdPhCDzH
         8v5didm0yVtheFkAydMwQ6kcMw/Brexhc0IxioJPtbfAZ3GyuK3unuxE6JK75fzxADdv
         9vlRXdwYw1YyxD2W0oKFFdfiDhVLaazVBKyJu3A7juKG2pYA3gxWdJDFw1LskZFtDGky
         xhrt+MWts9d8sfEB3ZJ9fqfqeq20rispAjj3xAtY0ctJZ5oJpXqeg6Ij5usqen1J1Cwd
         GQrw==
X-Forwarded-Encrypted: i=1; AL+hErHX4apyTNwBx3/fhIa8lC4shOdzJKEsaeW4LW5Riwi2H3rMR4O0sauWBHZmPoFpazm3Qrlx2RENxVMsGf5A@vger.kernel.org
X-Gm-Message-State: AB4q+uGlEXcvpyyG5UdDZh4w+YQUUNvDPlo52thwKs/JMzNNAZwCh2Lr
	DJKTWuQ7qErBXIMEtGLmH5y7k+X+QUFn/MlDlH9GdcLHkSNn4CPpdmYu
X-Gm-Gg: AZFdTZdKWT/hn19us11wC5hrylVdXGT1sRTP0mpOj7bjrpuu1fe6PUOf2ab6gbg7UYi
	694uzz3xVCufERKs+obUcwtUENJ/xULRAfigYuZmjYHTRs0i8AORgKK5BbTrUeP5aK/cyODmcNc
	wy2B7/rhhbCCAp7SbzXik7Qv4b9MO5zHtxd3ScTMzC4VtgUZdeTI6Uo8PqEMUcxB+m791ShgdgJ
	KD6kDW41xSu7+9yQXniFcziKKONleDmepk2YcugpIEZDsdISAPWA6/2SfPJWNeS/YMC2bKs9arY
	/JWORpweFOr0eOGRUQ/OKrlBm7oS1uWpbeUo8lWh6FvjIvrpkOgN0jg7dsO3kOFnsPD2dyYkziF
	/xl2+Wee8M/wEwZpFLxZLoGh8TCms78bwlHUzEDUnA2+af50OkXlC+Aw5PTmEseUqu+DpBzEe80
	4fgOuFMIF3IXW/eTJ59BgwILd1CQLio4aFnV8HKEFphtRpseSvL7i9BCZGrQLSqD/QhN/K1u11z
	pMlH4CL9bLo+Xyw+sQmgd8WvCM9Xq3T1dio9g87K9in3jI4z/CU9Fdu186uUqIFrp0t4B8PQI6y
	1v04t0aPsXM90pgzrpLzfbvx2VgNZ0EMhcrygZuP8P11gHUCiZZ6bwwq9qFefJ/ZQuGk
X-Received: by 2002:a05:7301:f23:b0:386:d310:4c1c with SMTP id 5a478bee46e88-3875216e25dmr4900564eec.21.1796468162668;
        Sat, 05 Dec 2026 02:56:02 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:56:01 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kees Cook <kees@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Date: Sat,  5 Dec 2026 10:55:46 +0000
Message-ID: <20261205105547.1251214-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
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

With MDWE (PR_MDWE_REFUSE_EXEC_GAIN), mmap() and mprotect() refuse to
make memory writable and executable, and MDWE is inherited across
execve() by default. But a program whose PT_GNU_STACK has PF_X still
gets a writable and executable stack: setup_arg_pages() adds VM_EXEC
with mprotect_fixup(), which doesn't check map_deny_write_exec().

Under MDWE, clear VM_EXEC for EXSTACK_ENABLE_X as for EXSTACK_DISABLE_X,
and warn once. Don't fail the exec: the marking can be an accident, as
in the first example of commit 47a2ebb7f505 ("execve: warn if process
starts with executable stack"). A marked program that runs code from
its stack gets SIGSEGV instead.

Fixes: b507808ebce2 ("mm: implement memory-deny-write-execute as a prctl")
Cc: <stable+noautosel@kernel.org> # code run from the stack gets SIGSEGV under MDWE
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 fs/exec.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..d23f87301abf 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -660,12 +660,21 @@ int setup_arg_pages(struct linux_binprm *bprm,
 	/*
 	 * Adjust stack execute permissions; explicitly enable for
 	 * EXSTACK_ENABLE_X, disable for EXSTACK_DISABLE_X and leave alone
-	 * (arch default) otherwise.
+	 * (arch default) otherwise. MDWE refuses writable and executable
+	 * memory, so under MDWE treat EXSTACK_ENABLE_X as EXSTACK_DISABLE_X.
+	 * The marking can be an accident, so don't fail the exec.
 	 */
-	if (unlikely(executable_stack == EXSTACK_ENABLE_X))
-		vm_flags |= VM_EXEC;
-	else if (executable_stack == EXSTACK_DISABLE_X)
+	if (unlikely(executable_stack == EXSTACK_ENABLE_X)) {
+		if (mm_flags_test(MMF_HAS_MDWE, mm)) {
+			pr_warn_once("process '%pD4' asked for an executable stack, not granted under MDWE\n",
+				     bprm->file);
+			vm_flags &= ~VM_EXEC;
+		} else {
+			vm_flags |= VM_EXEC;
+		}
+	} else if (executable_stack == EXSTACK_DISABLE_X) {
 		vm_flags &= ~VM_EXEC;
+	}
 	vm_flags |= mm->def_flags;
 	vm_flags |= VM_STACK_INCOMPLETE_SETUP;
 
-- 
2.53.0

