Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468157;
	b=muJa6mKlhCDe8EaqmiEE0tuQZMCS6DKoAG53llnI5k0yd9u5OtS2YxEKi1wIDqSZpBPL
	 m4mQ7R+zOZeGgwgSCf8hqNR7fpXwUa21G8IGqnJB5E4CaxVZTyNDVaPR6gwGstjDJiN+A
	 wnfWq4JtiMpnvYvKATvl0c0FB14HF8DWj9KgXqB7iqvaFO6ydLVJfDGJAp+LE9ycCPPtq
	 GC4tkDEQE/UDntk3oOFYpOHtwgkAlXcPWWzedJ9/f1WAA3LNWCYCftkb60QhQAY3Q3slg
	 KTB5MReNPYI5mRrAKhI1+z/hvFXRVTnVwiGCezCcDFHCcGXjSSeBnLVHNZBfYf7W14w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
	b=ciGVkO9JdsEUOprXHVCgUO99Sq09ECmP2yFIvDI7VLf1JYNgYmr03xKAPrPTRAxd2nzD
	 tI2ui7md+jUPvImup7zyXIZGvU6arYQaIzRoJgNooq0xEZP+7anDxTuN22cm4Gmdzkzk7
	 J6LsZTeuy8O2jxpZgSjJELc1pquYixuOozRdlPugItz59KgebryIzwEKEuHLKZGbq8Iym
	 SwfpR/4oqiPhZ9aAf2UOMphb+P5KoOcn4Cz8OFz0jnE7kMCjwuQXeB4xcmKMqPcyIpHWN
	 btDJNEFYA/B7cT1QJ72aeW7+5EnkanpuzWBZ1kyP7g8JIpoPhxg9mTkBcpdv8Oz1MdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz9hbG1p;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F395606A332
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 10:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F395606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz9hbG1p
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so2538964eec.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 02:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468156; x=1797072956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
        b=vz9hbG1pmEsagRg0Zls4E+ICieQaM10YAkT0osdBmazpLHMTvs2inRnahGgWYtaIVw
         AAZFbh2bIJbZMUerPMGp5OdstKzGlMhomnDWnnoiyy12ERlgq6NX1YU8zQG686WriWmL
         /WQBXZ+ntUcytSuTt/F+TXCXkMPZmkNNKfhKvOsZT8FjPJ6FrcSri/rxR32SdGygY1Zk
         rQ81NN9l1Fmp1M6Jvclxkd+gRL2PmGzeBSgaLok/jUxtaePW9C/oTutJ/m9id9sCR4Uh
         hPNL1uqQvIA4MeweIrCpPfGPVc8NDgy/vatoq0XThHRp0U1qHlzqYzMX4BjLjZ+E/kK7
         qmlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468156; x=1797072956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
        b=qNP1EDPhH27Aq8r9WgOVdgKJzPBubiWyVmYHhq0FKob2nvBwl2y3gp5vpz/8nktIwn
         lfhndZx+N8yn3rKCZJM0n15ZEM3/Oj9CPhj0RrV2EqU3wtIZuEntuW8Cx3eN2gMDyFdT
         1OQHgINPjjbNmd1pYnhH1NKH5n+Ikdne/9i977F9drFs+ODxWYQK7gYNYOq9YnF69Vj/
         l2bTDxTSXjWoMM+ioXVQgOR7ENXd/YIduZzkhbs6ht4M1PlkxQLq07oH0pVWlZfI9c2o
         9XiDvg6YZy+evwf/JzbxVNZ+EBdNtzh6b9U4dxfW1SfIS/IprgCRxWJSIMUwr6lY/3Kb
         iflA==
X-Forwarded-Encrypted: i=1; AL+hErGMyk5r2q0+y37jgdWGe77d3oUqI7n0llzKDTsty8EkWR22w21BR+FOyiNc+l/VAI5xsobYZEF1RNqrADuF@vger.kernel.org
X-Gm-Message-State: AB4q+uEs5Y1DO8VhGggBhUV9vuHTzGSwc00pJU1mE38yTnhOQdsb+as4
	vyz4q8UTZ+PZr1M1+4d6nojeVoGxAKi1Yeyy0ONjOkcD6oYecPGJ89rN
X-Gm-Gg: AZFdTZdl/YDl4VvODfGt0zIfH8bWXd/zmQvsFKUsjHTzVWfy1vBMlMEUVXPJBIrS+4J
	iI0rd1SFckiUXNrIAisru61FF/Lpa17IGczE3cNfxXMVhaHLIgDg7GowL5PXMePT/iHkn6ffQiY
	JkuzckgqpGfZVbvvjL/dvuBK508JxUubETnJIsJKpmZkgfmEh+7MYb2nM2P6SUjvvOG+o9Zj6op
	fxj1hD+qm5oDu3fC1+DWlILCVJmQKQhtYvXMlkm9/uhsCTMi3Zcd9npPkR2anxI1fT3/nOF1d+2
	RyvCZxU7CKGXmvpkUup1VzV0mjNa8ttuVDtpGJtKYy7rcwJY/XEL1zYsBDnuoF3KiGTAhIMHD3y
	OTmgOM5D/tFEYgHaIWedWOFLw64Dcxog67wHEEP/WrpfcPYUt9py5prLmKaLDAntEpmoi8fZfSh
	fupEuokKbPntUK3BVrxGaqDz23JZ16H6orGMIbIbQCgCKy7oQM7FrtVPHESM0sJVd0d98j61xnk
	SGQiqvOpCrps2bKur9BPOiZg1mScvs6F39+JIiShH7zWb869uXoobpP3l6RwJsF+GgeuUz31eB6
	9xhejH1/NwejH6R4xG45kapKk5ploqFiPmG8e4dBB4dIoZnDVBypy+J4r7xr+nKjFtXWUnm6h6h
	4sCSEwjB33sM=
X-Received: by 2002:a05:7300:1c1b:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38751e4fc8fmr4326726eec.0.1796468155986;
        Sat, 05 Dec 2026 02:55:55 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:55:55 -0800 (PST)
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
Subject: [PATCH 0/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Date: Sat,  5 Dec 2026 10:55:45 +0000
Message-ID: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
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

Under MDWE, a program whose PT_GNU_STACK has PF_X still gets a writable
and executable stack at execve(). Patch 1 drops VM_EXEC there, and
patch 2 adds a test.

Failing the exec is the other choice, and the one Kees Cook suggested
for such programs on the RFC that led to MDWE [1]. I chose to drop
VM_EXEC because the marking can be an accident, and today such a
program runs under MDWE unless it creates threads with glibc. The cost
is that a program that runs code from its stack gets SIGSEGV instead of
failing to start. I can switch to failing the exec.

Patch 1 leaves the arch default alone, so a program without
PT_GNU_STACK can still get an executable stack where that is the
default. "mm/vma: make brk mappings non-executable under MDWE" [2] in
mm-unstable drops VM_EXEC for brk() in that case too. I can do the same
for the stack.

Tested on mm-unstable in an x86_64 KVM guest: under MDWE, the stack of
a -z execstack program goes from rwxp to rw-p, and the new test cases
under MDWE fail without patch 1 and pass with it.

[1] https://lore.kernel.org/all/202204200952.F2B1F58D6B@keescook/
[2] https://patch.msgid.link/20261121-some-more-ai-fixes-v1-7-236e925d9b64@kernel.org

I used Claude Code to find the issue, write the patches and run the
tests. I reviewed the patches.

Hang Zhengyang (2):
  exec: don't honor PT_GNU_STACK PF_X under MDWE
  selftests/mm: test exec of a PT_GNU_STACK PF_X program under MDWE

 fs/exec.c                                   | 17 ++++++--
 tools/testing/selftests/mm/Makefile         |  3 ++
 tools/testing/selftests/mm/mdwe_execstack.c | 44 +++++++++++++++++++++
 tools/testing/selftests/mm/mdwe_test.c      | 43 ++++++++++++++++++++
 4 files changed, 103 insertions(+), 4 deletions(-)
 create mode 100644 tools/testing/selftests/mm/mdwe_execstack.c


base-commit: 2d2d9f22c9c7ae457ba93480ba82ebf57cbf0df8
-- 
2.53.0

