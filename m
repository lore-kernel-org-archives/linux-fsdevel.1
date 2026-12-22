Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797977542;
	b=b1bHliG+BNtmJkO7/22u24phklWAadKTp0As3ZfWqSuL9EZ3f7PBQsq/8NaaawSlzged
	 4PSyitgbKVNZCLAryxRyDATXoNu5gzySOWWE2k3JLyurkPaJAcZJe/xxBtPp7UZ8NZc+6
	 IvkNuRk9aAVl2V8IUeyb5H5fnWHmGsRqRVEgM5aQVtYKg4wcMBQnRlUlYuSMp5Xds+XC9
	 eZv/twBk+iw6EBgNNKnbJgFRZ2SqtPB9Pd3+1ygz3IPHmmRPuXrpU2F0VkhwFrnEoJLta
	 0AEbL2NOAL03libgYPwImGjXb59m5ZFXFW25LbH3H8w0jUOqHs64a+uZqHDVwWbyTsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977542;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=lGzSI7V2pgUtO1XQTUxLHdGEevyaDCZ/mXuxKHKesqc=;
	b=ai6uzkK9fEubt5auqRGqW5lsGe9Lj4ldbS8hISED7gW8Ef84/5NKD03AZYID7UBB4kPj
	 Ma+CdsGjKRcNWvHYGNy+QrbNLy/grpYqEFp0mKpzpno36tWhTVPg+xSanxxVQwb0IjcxC
	 B/kluoNtzXvd6+u1Psjtndm9qldCzRBpffRcKo646YGmYH3Esav+ZN5Va2p3kxYUzQQ7D
	 M8SlOptzdENMcdxW3iiX8u8SVaI82eDLfZW0lAbKfddvwiOYTfEJTYpyCKEWDL7E3gidd
	 MKAbkk06fq6/LOCO59x0e1C8G+CUWOu0sEwtDAA2U+ZI541rtzxMVR+9opLqsg0i3vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=NkkqQi27;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127CD606A31A;
	Tue, 22 Dec 2026 22:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=NkkqQi27
ARC-Seal: i=1; a=rsa-sha256; t=1797977486; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PvH9Sqlrc7EuVMCm1VnN51Q8jASJF/jBwsawVWOAfHZuG9H6cO3ZanAgjBcoX5WQteHxakuGlhq8vWQyrqYWtaVKIzdTfA8/0MH2kJVACM0N1weelh68ylLigs5Q+2V5QKEukzFQcrgG5csHIryH3kROeVEC8+YvKa1LtuUiqFk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797977486; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=lGzSI7V2pgUtO1XQTUxLHdGEevyaDCZ/mXuxKHKesqc=; 
	b=M06q5AmBgm6ZOZWS9V+IZjC/gDHX+VGazNhR4tTYR3Grv9RfIRZTvFvCzChk/U336NJQIw+K6zuJOCo+Co0S6NH+hrN6Du/4el8+3UgRYqHU1QpH41qHzUzdItE6BP2lXfq5kuUUn60Z7Xp2YHqXdMcfKWMPHax+l+MerEymsMg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=NkkqQi27MPN7LOfSpnyk/cFT12P4ZSvd1bQeJFrUiY4FrwE50NGxClEdf0/hYE8Yr6lEzXSgfioo3cwCC3T8rgfDlJcrCjdY+kxSxT4+B2q21oAONmo7wB84iXRmB3D93qcxNwZrVVI+eKEmxOGMb9mSq470z61+Cf7pAlb3NWg=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=lGzSI7V2pgUtO1XQTUxLHdGEevyaDCZ/mXuxKHKesqc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797977485044579.1093844996008;
	Tue, 22 Dec 2026 14:11:25 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Kees Cook <kees@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Max Filippov <jcmvbkbc@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Brian Mak <brian@bmak.me>,
	stable@vger.kernel.org
Subject: [PATCH] binfmt_elf_fdpic: Size the stack from the filled auxv
Date: Tue, 22 Dec 2026 14:10:42 -0800
Message-ID: <20261222221042.660336-1-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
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
X-ZohoMailClient: External

On 32-bit ARM with an MMU, CONFIG_VDSO=y, and CONFIG_BINFMT_ELF_FDPIC=y,
executing any FDPIC program hits BUG_ON(csp != sp) in
create_elf_fdpic_tables(). Any user who can run a program can trigger it.

The stack is sized from a count of the auxv entries that is made before
they are written. The count includes AT_VECTOR_SIZE_ARCH for ARCH_DLINFO,
but ARM doesn't define it, so AT_SYSINFO_EHDR isn't counted.

Commit c6a09e342f8e ("binfmt_elf_fdpic: fix AUXV size calculation when
ELF_HWCAP2 is defined") fixed a similar bug for another uncounted entry.
Instead of fixing the count again, fill saved_auxv first and take the
size from it. The layout of the stack doesn't change where the count was
right.

The entry has been missing from the count since commit 382e67aec6a7 ("ARM:
enable elf_fdpic on systems with an MMU"). At first, AT_SYSINFO_EHDR only
overwrote AT_HWCAP. It became a crash when the loader started to copy
saved_auxv.

Fixes: 10e29251be0e ("binfmt_elf_fdpic: fix /proc/<pid>/auxv")
Cc: stable@vger.kernel.org
Signed-off-by: Brian Mak <brian@bmak.me>
---
 fs/binfmt_elf_fdpic.c | 40 ++++++++++++----------------------------
 1 file changed, 12 insertions(+), 28 deletions(-)

diff --git a/fs/binfmt_elf_fdpic.c b/fs/binfmt_elf_fdpic.c
index d3872169f55e..3254ec4f1977 100644
--- a/fs/binfmt_elf_fdpic.c
+++ b/fs/binfmt_elf_fdpic.c
@@ -507,7 +507,7 @@ static int create_elf_fdpic_tables(struct linux_binprm *bprm,
 				   struct elf_fdpic_params *interp_params)
 {
 	const struct cred *cred = current_cred();
-	unsigned long sp, csp, nitems;
+	unsigned long sp, csp;
 	elf_caddr_t __user *argv, *envp;
 	size_t platform_len = 0, len;
 	char *k_platform, *k_base_platform;
@@ -591,33 +591,6 @@ static int create_elf_fdpic_tables(struct linux_binprm *bprm,
 		current->mm->context.interp_fdpic_loadmap = (unsigned long) sp;
 	}
 
-	/* force 16 byte _final_ alignment here for generality */
-#define DLINFO_ITEMS 15
-
-	nitems = 1 + DLINFO_ITEMS + (k_platform ? 1 : 0) +
-		(k_base_platform ? 1 : 0) + AT_VECTOR_SIZE_ARCH;
-
-	if (bprm->have_execfd)
-		nitems++;
-#ifdef ELF_HWCAP2
-	nitems++;
-#endif
-#ifdef ELF_HWCAP3
-	nitems++;
-#endif
-#ifdef ELF_HWCAP4
-	nitems++;
-#endif
-
-	csp = sp;
-	sp -= nitems * 2 * sizeof(unsigned long);
-	sp -= (bprm->envc + 1) * sizeof(char *);	/* envv[] */
-	sp -= (bprm->argc + 1) * sizeof(char *);	/* argv[] */
-	sp -= 1 * sizeof(unsigned long);		/* argc */
-
-	csp -= sp & 15UL;
-	sp -= sp & 15UL;
-
 	/* Create the ELF interpreter info */
 	elf_info = (elf_addr_t *)mm->saved_auxv;
 	/* update AT_VECTOR_SIZE_BASE if the number of NEW_AUX_ENT() changes */
@@ -677,6 +650,17 @@ static int create_elf_fdpic_tables(struct linux_binprm *bprm,
 	elf_info += 2;
 
 	ei_index = elf_info - (elf_addr_t *)mm->saved_auxv;
+
+	csp = sp;
+	sp -= ei_index * sizeof(elf_addr_t);
+	sp -= (bprm->envc + 1) * sizeof(char *);	/* envv[] */
+	sp -= (bprm->argc + 1) * sizeof(char *);	/* argv[] */
+	sp -= 1 * sizeof(unsigned long);		/* argc */
+
+	/* force 16 byte _final_ alignment here for generality */
+	csp -= sp & 15UL;
+	sp -= sp & 15UL;
+
 	csp -= ei_index * sizeof(elf_addr_t);
 
 	/* Put the elf_info on the stack in the right place.  */

base-commit: 36a892d0dc65d9e8720dba821643dd267079a54e
-- 
2.56.1

