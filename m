Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228937;
	b=Bty9dvg6HbITsYsyoUnYFG4o8w5rfirl1HbJfudi5QvsEOWTXRtQz+fxMKxoVeMMOpGL
	 0HXYM82fLjAuEOd07/ySZstMGPbNP7dTBbg09xv84VDIA5N10PO2nqekKjgqLS4TjS3dl
	 kQAjC8f3duQwfipMZektOXf7IQ0DwO3Tr1vpIMS8R8vDGGxOmX7nsuxAHiC9ZtAWd2vna
	 m5EwCtTVtuubOrKwplTI3DGCykufa8LE/7TfLP3l8Oxehs+ehx/m6UTWbE5yYsR9FyDJF
	 MJTUPHUqtfU/XyTWIo2RaBpedwhCWDjhs3WO/jxhoAAnf0LrIJ+gkZLTb2fcp/0QtTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lNdUauSAbeCsKxhJ9vOQNm1gO48jckgvZopn+nJUjcM=;
	b=SafUQYyWZ0ZKUMNf9S2nN8yNIRKyv10pw/4iE4/Fg2iICIevwPuZTthQ3cIJvGm6M4zU
	 SjUEQ37tsDkdc/tm1//z58PHywXTa+P4SylQTxnagh/rBbjtEYgYdGbc9f6rp5wlv9Xs1
	 ltef/Oany9fB6xgH/YyhliqsZElhyc7k6VENuvXseloalJbJOIpjO0xhtZ4UnszxmfI9A
	 8vicuCHnD8j5rWF4xYVIFlk7dn+NNeeWJkdWQa+RdnCpRMgrOj+ElXXPEL0FaO+HVuHE+
	 SOmMVoN4Et7e8idsS9lVXspJB4udnkopujuwR59Vzlns6SQ3B5wg1iQhWxMrh5YnKLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fG/kYjbi";
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ED5606A32E
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 06:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ED5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fG/kYjbi
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1b5e3f5d364so573333c88.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 22:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797228936; x=1797833736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNdUauSAbeCsKxhJ9vOQNm1gO48jckgvZopn+nJUjcM=;
        b=fG/kYjbiN2HC4B0OUY/0fYimOoAAq+8svxRtyr/iKGr1ZSelv/Vm9mr3GZlZSR8P11
         DaJxtM7k7hzSG0eHHtr3BnrbuR3gnGSbujWhY4MCKnEJmjNXjbBEhE8p+3jLdNTdsXcz
         DVRTbgNaNgrZSErxrS+pplg8O0py1wphb8BzWULBhWDfOPw4oDBeFIGxT3N8hG+avX33
         4Mrwq11Xfk9Y/ezAxEtyv5C6TsY+g5LzfscHojEaHALzjf9ow5G2BaDjUO/i6HNT7mwY
         FoVtPdc7UKcRLh/nTjeYLWLRL+2WoMI/O0UAoVL8WOGHuuvJWvQQMiSNEhUg3Wo7NyAo
         RNjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228936; x=1797833736;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNdUauSAbeCsKxhJ9vOQNm1gO48jckgvZopn+nJUjcM=;
        b=mdzb7ZI0ry5UnwaOV0/aH8BwBeLNWoivPLg7tsc4XKWhPcCCOLQme/OxDp6ekXnJBY
         HJlW+LjwHrmoH8Co4HKUAZI5UNgAh60/Q8YZZA3hAKGR3zMJW77NSJ9HP4khpLyAV8hd
         VZJ3lVDx1YUVOYMuO6XvJoKd0ZL4NfSf7zTrvwnpZZcVlZQojEP9+1ort//TWO7e2yeZ
         XQibsW51OkqCpfNtMSH4R0BcdfxtJiirKMli7DM3WxyJpFgHNealYo69PeNeosaTWF7o
         1gWBbmhaFcgRo4Ztc6A22epg1ZW2qqb6axjVm7dYTIWPVL91vLP0DnVFSzphsDlpIkET
         IvCA==
X-Forwarded-Encrypted: i=1; AL+hErFvDiEtroZbKRxrnSKnVS/o1WqRSgwMMUVKpvNtAeN3fjPOoKFNenuiLViRiU8KvLH03/8MHHdM91kBTWjT@vger.kernel.org
X-Gm-Message-State: AB4q+uENkWmTLMbiTr6lsiNL8j/GFR6u3Wn5gdAgvaOvHx8wDdvBtGAL
	fZXCbIxKLQcefZOW0jHFGvrdU2FhXrW5nzbAO0n51ZEMC4h9UO5hSonr
X-Gm-Gg: AZFdTZfbHh3IpCPOmdsE7yENfxG5u515BzJvbS3GcWNl9flbjPqCk954hpsqnBzy0U8
	DXIVU5hXYWj4ZGI2PvSZqpxrE3L1VqX1MH/3XtHWgg7LIeOOcHk5rK/IMa/Z8bonzazIgJm1vs7
	4u5rhbnJa+y2Gq+jRHWOFYKLkygaJ+Xc5oRnlpm1UK7IFYu82IK11qi0ZKDbUBZSt55sJFFQWyH
	obQMSpXgr8Rf3nOL4YuGzN/NA/BLmJ2+zUjJs/zmXSneR1cReKHNSjvd+HsCSDxvHRfqSBAU/T3
	mGHXNNPH3/HYRBEfL5grNQUiYQaBInFNLaNsb0jWgDDb4y8FYU5rU1eFuxYBsBxXSgMK6RqI8IM
	/D2ZBAJH6k4gcSA0d46k1HiF/3budXMuapDCFXrZadUWbjak27j0mvOgr6KnTcJxO95R75pdxdT
	TvBPtSHMZmBpOD0sUCo4rd04Uz/Jqotg4m8QORCNKF2IL446x1gM25a/nwx9JIrHuaL/mfEKAYt
	wflALzDp9fsCiYPLIaf8+lP7ESYsrIB1cihbLVM0nXMcxgd0OjPbY9mzEBoqjvap00h+zeTcixV
	sz+Hj8Z75rN7r5PY8q/8jihiMLeHUmtU/GXUhyotkLoikdpb0T9wJVN2N5TgYxdmYtOCs/vhDp/
	4OJSHffqRkV/+J1gF5YRQX4Y4TPCICLI0M5bAQA==
X-Received: by 2002:a05:693c:3b07:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389fc9305b5mr7306604eec.11.1797228935779;
        Sun, 13 Dec 2026 22:15:35 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm29174687eec.19.2026.12.13.22.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:15:35 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jann Horn <jannh@google.com>,
	Alexey Dobriyan <adobriyan@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Paul Moore <paul@paul-moore.com>,
	Chen Linxuan <me@black-desk.cn>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	criu@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH v2 0/2] proc: restrict access to /proc/<pid>/timers
Date: Mon, 14 Dec 2026 06:15:23 +0000
Message-ID: <20261214061525.98810-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

/proc/<pid>/timers prints the sigev_value of each timer as a raw
pointer, and everybody can read it.

Patch 1 makes the file readable by the owner of the task only.

Patch 2 makes a file that was opened before a set-user-ID execve() stop
working, the same way commit 77b9b342af64 ("proc: stop the ksm files at
a privileged execve()") does it for the ksm files.

Changes in v2:
- Patch 2: define exec_id and call proc_exec_id_open() in one statement
  (Alexey)
- Pick up Tested-by for patch 1
- Link to v1: https://lore.kernel.org/r/20261210233538.29552-1-dennylin0707@gmail.com

Hungyu Lin (2):
  proc: restrict access to /proc/<pid>/timers
  proc: stop the timers file at a privileged execve()

 fs/proc/base.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

