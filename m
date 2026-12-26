Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798309622;
	b=kW+z2D3zX/uhd5DzOPbsZXMSI86a5BsFc0hyP7UCc6uZ4mIe0eg8VoXJf6S1RdmPg0uN
	 EOV1AFp5fKS1R3e/EyNc7yK9s4KTIeBHuScXDSy9kN+TrYnX5f2uK3/ubB2BqRf7Ixdak
	 4hjBN8j/u0o5AbCG+90ExS1rQONXrrZl+lT8sZid9s1BiFp3FaMuvdPpraJ+Vc5hlMr3a
	 vTjEW4R5U2+jmZfUytp8zBEFr1a1a+1iwvUiMn99QOvzBiFzI/7ug53CnmKlsYKYngLUw
	 KsO/fGkXdS9IrJkrVLYepEFFoTLobN9dzugqJO1JmipuIhKPA1TAHOkputxNNTc+dWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=j+d0G8JiMnck7LZwulgWksH30K/yUYQqGois5rU4J/k=;
	b=fXOgZ0drRM7j411jJKmP1kR0/ng2kEv0AGYPJEy2TBeLDHXshNM+VhCdFHk1HCS54UzE
	 AtyxNV0yHmO6PzuCJYfkcuaPj6sV8eFj89KulRsZlfOQoAL9MkLcBH769ICNN8Qh37xF9
	 RLVOQGBlWIJovUSksR8OP9FCz8QmPtJ0FYQ4cSTYEHm1B4CYrh4/vDU70sCmwzMHdkq8J
	 PZp9qp4FiltbAip3WOpyxlSwMqL9Wx1Lj1cWFVI5lnebjW6kQFvFTHHH59kCwlTLxP61i
	 d9guX1aWZZe5JlhXA2Y/VSeA+5OLszvHWso53pX/f0w/vnu1BzpHwHz4FkxFwo2JNhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTLB4neL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACC4606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 18:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ACC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTLB4neL
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so2605846a91.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 10:27:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798309621; cv=none;
        d=google.com; s=arc-20260327;
        b=B3SGi4X3t/iZI9wRkuR7dx5Jv9VtRpzgNvQux9Tebx3l3m2MBMcunQlsYineMNLNPx
         kJn0DX6/UzlgIX94Gev2YMpzANuXBfnI+XByHWc7+QUoYokKszrO/3Y3R/qAUn1MIzld
         50Bxbw6K6iXC0nI4BICPKP2AiRCfHahhWzLjos4FCzogDvbexKKF/PFhIfeQuExhFd3i
         UVcAgBPDGxdQd0gFsVo3IB65zSCUom34zo/2G8UqMCeOUU/vG8FPhng9dIEntM74BfNc
         gOm1/KoxQ6bZ0JVnn0zE+/704R3ntqxfzovP4UvQq6F2pjG3bXmbWrZ/e22mPacm/8tg
         oYQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=j+d0G8JiMnck7LZwulgWksH30K/yUYQqGois5rU4J/k=;
        fh=XbaseUwDJkZi5G5v5BZtxPw9HN8RgfwyYLo4TH2jebo=;
        b=lc1kjtYxSrWxLbwasROHY1wZh5dgI/ZFBMevEA/7UuhOGKgrcbuJ8WsojbTJSah9zK
         T55F0dVNdgxYeVnkHZExz8zo0OFUqfkoMTW2lZYUKobgMhDn0RxY6iNK9/hG4a4XdTUW
         MioOTSvi97Bt9NnM60Y3n8OQTgNglCeCzPdUAiI0VqQGs/Inf04xYxDgA7wDdjHDX3Bp
         Vaum3tHpiTBb0YD3k1GIxr0Ji25bOeFleivRLLdIXxdXvkUUfdV+HljG2VvHTIh0Cwea
         cibSpLmPD7S+RskGXbul56c++0IaeySgUGUy59K4ktZNbVDm/aaCvqKTrSPcHOuwYPtW
         Q9eQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309621; x=1798914421; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j+d0G8JiMnck7LZwulgWksH30K/yUYQqGois5rU4J/k=;
        b=iTLB4neLP0g+YnkTXgi6jIF5o8H/Cs0QIVe5KYWjJKY7FnjlqQVpc2NiHLO1tvaJkJ
         bl1LAoAGmGAsMcbVjPJMQjyF5ri/wRL7Ybt8//OylKzpkavyfXXilxw+8UB6VMj5UAjc
         ofRzD750+g6xBr+qVx3roeAcsUxPTj7DqdnjVyQyVvbdeswbr6rZvzDKkpCw6uf7KHya
         vWPI/LVzNCC1mePYdtAd00Fb3GdXoyI3Jr9Ier0CEGVQzYggkKc5h5/V17nWyILIKvyP
         d/cjQ9wJmAyG5FgF/9bPnzwRfxtW0w5Md4mNrfQeUl0NfUtdz08botY27qsCFHM+cmyb
         ZAsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309621; x=1798914421;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j+d0G8JiMnck7LZwulgWksH30K/yUYQqGois5rU4J/k=;
        b=s+7g2blqarPRtqeP7/4wE6ElDC62ulR5E4k6MEN2pjRQQSTwXfZzTsdGLRMkGWv0Uo
         FAS8/u7E70c4JBM1RHLW82oJ0c2vS+Xfha1kz42u1Sf5LhK8dHM/Lto1mN5wSnhwt8sC
         e7aAMjBlZif2UGqGLuRXOaVxAUwNP3yUyyC2SHdVGYWJqHJGSIaK2FGmOjYyedPGSb1G
         Zfk26Vmjc9Gps+/ghFe0pAFUocySkz36f/92ReuN5ulshRkIIxdDEfFcX0xgUS14771H
         922JTpn1Nrx9B2HIEbxRHfBU3jJ6xjS1b1Y2x6U1bpviIFQ4VemDg+zH30i72tBXZlff
         m3PQ==
X-Forwarded-Encrypted: i=1; AL+hErH+FRC41s7Pbr/4VvWPYrRXJ40NYBS1Lw1bab1SIUUV2uUKUQ/lSeiRK9XbmA7JwzEAmODLn4jRrBkSiEF3@vger.kernel.org
X-Gm-Message-State: AB4q+uFfTu+b9DQ4QOS2GCh+4PX3jbjj7sniQmxHYHlfZEKebCJwIbXG
	XSAEHKCc2j6Y5e04lEzuMd3H55i1wrZns54Pbm2iS26TUJElQbk/p9K7mZsJW5S1BVvU+op7Utk
	woxjiVCECF2lcCQC90uCb78pUWKxymyRkzhidhZvpsQ==
X-Gm-Gg: AZFdTZdYsv0c+gX43Xw0fyIxVqSzKzcM6fxNWPtBiwIjmG2A7OWK3Hv+Ggo0uA/h8+h
	UopRtMyMk5M3PLykKtlbHIbZn7VMGBqxPcY+soFWt0w1T2lHh9As1FwPFpfUyKKglsN5dcZyGN6
	sDWbKSf8ZWImvwY+7AjAL/xdAUHo6ivawYJUfLwGKKrqFgvxOODAl2T/YdwU3wa6a9DtlIAP/CV
	yIsuiezA643HdfXsvE3N9KdheDqce8WoErlZbD85KbytRcdU4GVAX9HCyXLb79mxfQU9jl0k6x3
	aKlPSxeyZfIgDdtxfHV9ojvpZ/Wl/mcj/SBQr1AHo5tkfXMrZ+bJIH0+aQNi79B/T7jf6wBIQGb
	SGtHoyi9mgWP1ljr0UwULp2mrfx1hT5y261e4aYJTjHtVqpxtX2PPM0/mR1BI9br25cVyjR1C85
	cR5++L2H4EzvY0J+KLjegY+x2iTdo9kq16Lk3EtHIiJUwudZDz6MX8YEUMLFdM8rZXoov3jVCLi
	Tk=
X-Received: by 2002:a17:90b:56c4:b0:3bb:f927:d8a5 with SMTP id
 98e67ed59e1d1-3bbf927da8dmr8548939a91.3.1798309620914; Sat, 26 Dec 2026
 10:27:00 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dorian hoevelmannn <dori.hoevel@gmail.com>
Date: Sat, 26 Dec 2026 19:26:48 +0100
X-Gm-Features: Aa3M54r7lIb0gYtfcPkuWcVAd-2xMs1Gf-MIWgmF2EEVbnbNDJBkzEldsvTxw20
Message-ID: <CANNEG3VfEAuGDUk=pqWjLKSGfieTr-WV+G6L48F4FsZ_B7-B9g@mail.gmail.com>
Subject: Re: [fuse-devel] Debugging a stale kernel cache during file growth
To: miklos@szeredi.hu, willy@infradead.org, ab@fmap.me
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, amir73il@gmail.com, shawnq1@163.com
Content-Type: multipart/mixed; boundary="00000000000026de1606638d96c3"

--00000000000026de1606638d96c3
Content-Type: text/plain; charset="UTF-8"

Hi,

(Sent again as plain text, the lists rejected the first mail because
of its HTML part. Sorry for the duplicate.)

This is an answer to
https://lore.kernel.org/linux-fsdevel/ajGabryrn7A2VUAq@casper.infradead.org/

We see the same zeros with sshfs, so I tried the two changes from this
thread together on 7.4: drop the page before i_size is raised, and let
filemap_read() try again if the folio was dropped. They work, and also
fix two cases that were not mentioned here.

The attached grow.c serves one file from /dev/fuse. It has 1000 bytes
and then 3000 on the server, never a zero byte, and
statx(AT_STATX_FORCE_SYNC) tells the kernel. How often there were
zeros in 1000 rounds, on 7.4 with 4 CPUs:

                                                 7.4   +fuse    +mm   +both
  1 READ under way, answered with 1000 bytes    1000       0   1000       0
  2 page in the cache, one reader                997       0    998       0
  3 READ under way, answered with 3000 bytes,
    the kernel learns 2000 and 3000 meanwhile   1000       0    999       0
  4 first byte written through a shared
    mapping: zeros in the file on the server    1000       0   1000       0

  2 with 8 readers                                 -    9.7%   100%      0%

(The last line: 30000 rounds with +fuse and +both, 5000 with +mm.)
Debian's 6.12.115 gives the same as 7.4 without the patch.

The zeros in case 4 are not only read, they overwrite data on the
server: the page with the old EOF is dirty through a shared mapping,
fuse_change_attributes() raises i_size, and then
invalidate_inode_pages2() writes the page back up to the new size. If
the page is written back before i_size is raised, it is cut at the old
size.

Case 3 comes from truncate_pagecache(inode, attr->size) after fi->lock
is dropped. If the file has grown again by then, it zeroes the end of
a page that has been read with the newer data. When the size grows,
there is nothing to truncate.

The last line of the table is the window that Miklos described: a
reader has the folio, but has not looked at i_size yet. It needs the
check in filemap_read(). With one reader I did not hit it.

The change in fs/fuse is close to Nikolay's patch from April. The
differences: it checks attr_version and FUSE_I_SIZE_UNSTABLE again
before it sets any attribute, and truncates only if the file has
become smaller. It does not take the inode lock. It also does this
with FUSE_EXPLICIT_INVAL_DATA, as the zeros do not come from the
server; so it should cover "fuse: clear the old EOF tail on getattr
size growth" (20261128111532.3209985-1-shawnq1@163.com) too, but I
have not run that test.

Tested with the reproducer, fsx (20000 operations, three seeds, on two
libfuse passthrough file systems) and four of the fuse selftests, also
with PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and DEBUG_VM: no failure and no
warning. Not tested: the rest of xfstests, large folios as the page
with the old EOF, virtiofs, DAX, other architectures, and what the
check in filemap_read() costs.

With sshfs on 7.4 (files that grow on the server every 2 ms, eight
readers, a test version that looks at the size at each open), 138 of
1,839,944 reads had zeros; with both changes 0 of 1,890,551, at about
the same number of reads per second.

NFS, 9p and SMB raise i_size before they invalidate, too. The change
in filemap_read() alone does not help them.

grow.c has a fifth case, which this patch does not change: a WRITE
that extends the file is under way, another program opens and reads
the file, and after write() has returned, reads give zeros until the
page is dropped. No growth on the server is needed. David Crawshaw's
series (20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev) fixes that
here: 1000 of 1000 without, 0 with its first patch.

The reproducer (one file, no libfuse; it runs in a user namespace) and
the patch are attached.

AI tools were used in finding this and in preparing the patch.

--00000000000026de1606638d96c3
Content-Type: text/x-patch; charset="US-ASCII"; name="fuse-zeros.patch"
Content-Disposition: attachment; filename="fuse-zeros.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my4r3jrr1>
X-Attachment-Id: f_my4r3jrr1

LS0tIGEvZnMvZnVzZS9pbm9kZS5jCisrKyBiL2ZzL2Z1c2UvaW5vZGUuYwpAQCAtMzUyLDcgKzM1
Miw5IEBACiAJdTMyIGNhY2hlX21hc2s7CiAJbG9mZl90IG9sZHNpemU7CiAJc3RydWN0IHRpbWVz
cGVjNjQgb2xkX210aW1lOworCWJvb2wgZHJvcHBlZCA9IGZhbHNlOwogCityZXRyeToKIAlzcGlu
X2xvY2soJmZpLT5sb2NrKTsKIAkvKgogCSAqIEluIGNhc2Ugb2Ygd3JpdGViYWNrX2NhY2hlIGVu
YWJsZWQsIHdyaXRlcyB1cGRhdGUgbXRpbWUsIGN0aW1lIGFuZApAQCAtMzc4LDExICszODAsMjYg
QEAKIAkJcmV0dXJuOwogCX0KIAorCS8qCisJICogVGhlIGZpbGUgaGFzIGdyb3duIG9uIHRoZSBz
ZXJ2ZXIuICBUaGUgcGFnZSB3aXRoIHRoZSBvbGQgRU9GIGlzCisJICogZmlsbGVkIHVwIHdpdGgg
emVyb3M6IGRyb3AgaXQgYmVmb3JlIGlfc2l6ZSBtYWtlcyB0aGVtIHZpc2libGUsIGFuZAorCSAq
IHdyaXRlIGl0IGJhY2ssIGlmIGl0IGlzIGRpcnR5LCB3aGlsZSBpX3NpemUgc3RpbGwgY3V0cyB0
aGVtIG9mZi4KKwkgKiBXaG9ldmVyIHJlYWRzIHRoZSBwYWdlIGFnYWluIGdldHMgdGhlIG5ldyBk
YXRhIGZyb20gdGhlIHNlcnZlci4KKwkgKi8KKwlvbGRzaXplID0gaW5vZGUtPmlfc2l6ZTsKKwlp
ZiAoIWRyb3BwZWQgJiYgIWNhY2hlX21hc2sgJiYgU19JU1JFRyhpbm9kZS0+aV9tb2RlKSAmJiBv
bGRzaXplICYmCisJICAgIGF0dHItPnNpemUgPiBvbGRzaXplICYmICFGVVNFX0lTX0VYVE1BUF9E
QVgoaW5vZGUpKSB7CisJCXNwaW5fdW5sb2NrKCZmaS0+bG9jayk7CisJCWludmFsaWRhdGVfaW5v
ZGVfcGFnZXMyX3JhbmdlKGlub2RlLT5pX21hcHBpbmcsCisJCQkJCSAgICAgIG9sZHNpemUgPj4g
UEFHRV9TSElGVCwgLTEpOworCQlkcm9wcGVkID0gdHJ1ZTsKKwkJZ290byByZXRyeTsKKwl9CisK
IAlvbGRfbXRpbWUgPSBpbm9kZV9nZXRfbXRpbWUoaW5vZGUpOwogCWZ1c2VfY2hhbmdlX2F0dHJp
YnV0ZXNfY29tbW9uKGlub2RlLCBhdHRyLCBzeCwgYXR0cl92YWxpZCwgY2FjaGVfbWFzaywKIAkJ
CQkgICAgICBldmljdF9jdHIpOwogCi0Jb2xkc2l6ZSA9IGlub2RlLT5pX3NpemU7CiAJaWYgKG9s
ZHNpemUgIT0gYXR0ci0+c2l6ZSAmJiAhZnVzZV9zaXplX2NoYW5nZV9hbGxvd2VkKGlub2RlKSkg
ewogCQlzcGluX3VubG9jaygmZmktPmxvY2spOwogCQlyZXR1cm47CkBAIC00MDAsNyArNDE3LDgg
QEAKIAkJYm9vbCBpbnZhbCA9IGZhbHNlOwogCiAJCWlmIChvbGRzaXplICE9IGF0dHItPnNpemUp
IHsKLQkJCXRydW5jYXRlX3BhZ2VjYWNoZShpbm9kZSwgYXR0ci0+c2l6ZSk7CisJCQlpZiAoYXR0
ci0+c2l6ZSA8IG9sZHNpemUpCisJCQkJdHJ1bmNhdGVfcGFnZWNhY2hlKGlub2RlLCBhdHRyLT5z
aXplKTsKIAkJCWlmICghZmMtPmV4cGxpY2l0X2ludmFsX2RhdGEpCiAJCQkJaW52YWwgPSB0cnVl
OwogCQl9IGVsc2UgaWYgKGZjLT5hdXRvX2ludmFsX2RhdGEpIHsKLS0tIGEvbW0vZmlsZW1hcC5j
CisrKyBiL21tL2ZpbGVtYXAuYwpAQCAtMjkwMyw2ICsyOTAzLDE3IEBACiAKIAkJCWNvcGllZCA9
IGNvcHlfZm9saW9fdG9faXRlcihmb2xpbywgb2Zmc2V0LCBieXRlcywgaXRlcik7CiAKKwkJCS8q
CisJCQkgKiBJZiBhIGZpbGUgaGFzIGdyb3duIG9uIGEgc2VydmVyLCB0aGUgZmlsZSBzeXN0ZW0K
KwkJCSAqIGRyb3BzIHRoZSBmb2xpbyB3aXRoIHRoZSBvbGQgRU9GIGJlZm9yZSBpdCB1cGRhdGVz
CisJCQkgKiBpX3NpemUuICBUaGVuIHdlIG1heSBoYXZlIGNvcGllZCB0aGUgemVyb3MgYWZ0ZXIg
dGhlCisJCQkgKiBvbGQgRU9GOiByZWFkIGFnYWluLgorCQkJICovCisJCQlpZiAodW5saWtlbHko
IVJFQURfT05DRShmb2xpby0+bWFwcGluZykpKSB7CisJCQkJaW92X2l0ZXJfcmV2ZXJ0KGl0ZXIs
IGNvcGllZCk7CisJCQkJYnJlYWs7CisJCQl9CisKIAkJCWFscmVhZHlfcmVhZCArPSBjb3BpZWQ7
CiAJCQlpb2NiLT5raV9wb3MgKz0gY29waWVkOwogCQkJbGFzdF9wb3MgPSBpb2NiLT5raV9wb3M7
Cg==
--00000000000026de1606638d96c3
Content-Type: text/x-csrc; charset="US-ASCII"; name="grow.c"
Content-Disposition: attachment; filename="grow.c"
Content-Transfer-Encoding: base64
Content-ID: <f_my4r3jrg0>
X-Attachment-Id: f_my4r3jrg0

LyogZ3Jvdy5jOiBhIGZpbGUgZ3Jvd3Mgb24gdGhlIHNlcnZlciBvZiBhIEZVU0UgZmlsZSBzeXN0
ZW07IGRvIHByb2dyYW1zIGdldCB6ZXJvcyBpbnN0ZWFkIG9mIHRoZSBuZXcgZGF0YT8gIE5vIGxp
YmZ1c2U6IHRoaXMgaXMgc2VydmVyIGFuZCBjbGllbnQuCiAqIGNjIC1PMiAtcHRocmVhZCAtbyBn
cm93IGdyb3cuYyAmJiB1bnNoYXJlIC1Vcm0gLS1wcm9wYWdhdGlvbiBzbGF2ZSAuL2dyb3cgW3Jv
dW5kc10gW2Nhc2VdIFtyZWFkZXJzIGluIGNhc2UgMl0gICAgICAob3IgYXMgcm9vdCkKICogVGhl
IGZpbGUgaG9sZHMgbm8gemVybyBieXRlLiAgSXQgaGFzIDEwMDAgYnl0ZXMsIHRoZW4gMzAwMCBv
biB0aGUgc2VydmVyLCB0aGVuIHN0YXR4KCkgdGVsbHMgdGhlIGtlcm5lbC4gIEV4aXQgMSA9IHpl
cm9zLiAqLwojZGVmaW5lIF9HTlVfU09VUkNFCiNpbmNsdWRlIDxlcnJuby5oPgojaW5jbHVkZSA8
ZmNudGwuaD4KI2luY2x1ZGUgPGxpbnV4L2Z1c2UuaD4KI2luY2x1ZGUgPHB0aHJlYWQuaD4KI2lu
Y2x1ZGUgPHNpZ25hbC5oPgojaW5jbHVkZSA8c3RkaW8uaD4KI2luY2x1ZGUgPHN0ZGxpYi5oPgoj
aW5jbHVkZSA8c3RyaW5nLmg+CiNpbmNsdWRlIDxzeXMvbW1hbi5oPgojaW5jbHVkZSA8c3lzL21v
dW50Lmg+CiNpbmNsdWRlIDxzeXMvc3RhdC5oPgojaW5jbHVkZSA8c3lzL3Vpby5oPgojaW5jbHVk
ZSA8dW5pc3RkLmg+CgpzdGF0aWMgaW50IGRldiwgZmQsIHJlYWRlcnMgPSAxOwpzdGF0aWMgY2hh
ciBkYXRhWzQwOTZdLCBwYXRoWzY0XTsKc3RhdGljIHZvbGF0aWxlIGludCBzaXplLCBnZXRhdHRy
cywgaGVsZCwgc3RvcDsKLyogaG9sZDogMSA9IGFuc3dlciBhIFJFQUQgd2l0aCB0aGUgZGF0YSBv
ZiBub3csIGJ1dCBsYXRlcjsgMiA9IGxvb2sgYXQgdGhlIGRhdGEgbGF0ZXIsIHRvbzsgMyA9IGhv
bGQgYmFjayBhIFdSSVRFICovCnN0YXRpYyB2b2xhdGlsZSBpbnQgaG9sZDsKc3RhdGljIHN0cnVj
dCB7IHN0cnVjdCBmdXNlX291dF9oZWFkZXIgaDsgY2hhciBiWzQwOTZdOyB9IGxhdGU7CgpzdGF0
aWMgdm9pZCByZXBseSh1aW50NjRfdCBpZCwgY29uc3Qgdm9pZCAqYiwgc2l6ZV90IG4pCnsKCXN0
cnVjdCBmdXNlX291dF9oZWFkZXIgaCA9IHsgc2l6ZW9mKGgpICsgbiwgMCwgaWQgfTsKCXN0cnVj
dCBpb3ZlYyB2WzJdID0geyB7ICZoLCBzaXplb2YoaCkgfSwgeyAodm9pZCAqKWIsIG4gfSB9OwoJ
aWYgKHdyaXRldihkZXYsIHYsIDIpIDwgMCAmJiBlcnJubyAhPSBFTk9FTlQpIHBlcnJvcigicmVw
bHkiKTsKfQpzdGF0aWMgc3RydWN0IGZ1c2VfYXR0ciBhdHRyKHVpbnQ2NF90IGlubykKewoJc3Ry
dWN0IGZ1c2VfYXR0ciBhID0geyAuaW5vID0gaW5vLCAubmxpbmsgPSAxLCAuc2l6ZSA9IGlubyA9
PSAxID8gMCA6IHNpemUsIC5tb2RlID0gaW5vID09IDEgPyBTX0lGRElSIHwgMDc1NSA6IFNfSUZS
RUcgfCAwNjQ0IH07CglyZXR1cm4gYTsKfQpzdGF0aWMgdm9pZCBmaWxsX2xhdGUodm9pZCkgeyBt
ZW1jcHkobGF0ZS5iLCBkYXRhLCBzaXplKTsgbGF0ZS5oLmxlbiA9IHNpemVvZihsYXRlLmgpICsg
c2l6ZTsgfQoKc3RhdGljIHZvaWQgKnNlcnZlcih2b2lkICp1KQp7CglzdGF0aWMgdW5pb24geyBz
dHJ1Y3QgZnVzZV9pbl9oZWFkZXIgaDsgY2hhciBiWzEgPDwgMjBdOyB9IHI7Cgl3aGlsZSAocmVh
ZChkZXYsICZyLCBzaXplb2YocikpID4gMCkgewoJCXZvaWQgKmFyZyA9ICZyLmggKyAxOwoJCXN3
aXRjaCAoci5oLm9wY29kZSkgewoJCWNhc2UgRlVTRV9JTklUOiB7CgkJCXN0cnVjdCBmdXNlX2lu
aXRfb3V0IG8gPSB7IC5tYWpvciA9IDcsIC5taW5vciA9IDMxLCAubWF4X3dyaXRlID0gNDA5Niwg
Lm1heF9iYWNrZ3JvdW5kID0gOSwgLmNvbmdlc3Rpb25fdGhyZXNob2xkID0gOSB9OwoJCQlyZXBs
eShyLmgudW5pcXVlLCAmbywgc2l6ZW9mKG8pKTsgYnJlYWs7IH0KCQljYXNlIEZVU0VfTE9PS1VQ
OiB7CgkJCXN0cnVjdCBmdXNlX2VudHJ5X291dCBvID0geyAubm9kZWlkID0gMiwgLmVudHJ5X3Zh
bGlkID0gMzYwMCwgLmF0dHJfdmFsaWQgPSAzNjAwLCAuYXR0ciA9IGF0dHIoMikgfTsKCQkJcmVw
bHkoci5oLnVuaXF1ZSwgJm8sIHNpemVvZihvKSk7IGJyZWFrOyB9CgkJY2FzZSBGVVNFX0dFVEFU
VFI6IHsKCQkJc3RydWN0IGZ1c2VfYXR0cl9vdXQgbyA9IHsgLmF0dHJfdmFsaWQgPSAzNjAwLCAu
YXR0ciA9IGF0dHIoci5oLm5vZGVpZCkgfTsKCQkJcmVwbHkoci5oLnVuaXF1ZSwgJm8sIHNpemVv
ZihvKSk7IGdldGF0dHJzKys7IGJyZWFrOyB9CgkJY2FzZSBGVVNFX09QRU46IHsgc3RydWN0IGZ1
c2Vfb3Blbl9vdXQgbyA9IHsgMCB9OyByZXBseShyLmgudW5pcXVlLCAmbywgc2l6ZW9mKG8pKTsg
YnJlYWs7IH0KCQljYXNlIEZVU0VfUkVBRDoKCQkJaWYgKGhvbGQgPT0gMSB8fCBob2xkID09IDIp
IHsgbGF0ZS5oLnVuaXF1ZSA9IHIuaC51bmlxdWU7IGlmIChob2xkID09IDEpIGZpbGxfbGF0ZSgp
OyBoZWxkID0gMTsgYnJlYWs7IH0KCQkJcmVwbHkoci5oLnVuaXF1ZSwgZGF0YSwgc2l6ZSk7IGJy
ZWFrOwoJCWNhc2UgRlVTRV9XUklURTogewoJCQlzdHJ1Y3QgZnVzZV93cml0ZV9pbiAqdyA9IGFy
Zzsgc3RydWN0IGZ1c2Vfd3JpdGVfb3V0IG8gPSB7IC5zaXplID0gdy0+c2l6ZSB9OwoJCQlpZiAo
aG9sZCA9PSAzKSB7IG1lbWNweShsYXRlLmIsICZvLCBzaXplb2YobykpOyBsYXRlLmgubGVuID0g
c2l6ZW9mKGxhdGUuaCkgKyBzaXplb2Yobyk7IGxhdGUuaC51bmlxdWUgPSByLmgudW5pcXVlOyBo
ZWxkID0gMTsgYnJlYWs7IH0KCQkJbWVtY3B5KGRhdGEgKyB3LT5vZmZzZXQsIHcgKyAxLCB3LT5z
aXplKTsgcmVwbHkoci5oLnVuaXF1ZSwgJm8sIHNpemVvZihvKSk7IGJyZWFrOyB9CgkJY2FzZSBG
VVNFX0ZPUkdFVDogY2FzZSBGVVNFX0JBVENIX0ZPUkdFVDogYnJlYWs7CgkJY2FzZSBGVVNFX0ZM
VVNIOiBjYXNlIEZVU0VfUkVMRUFTRTogY2FzZSBGVVNFX0ZTWU5DOiByZXBseShyLmgudW5pcXVl
LCBOVUxMLCAwKTsgYnJlYWs7CgkJZGVmYXVsdDogeyBzdHJ1Y3QgZnVzZV9vdXRfaGVhZGVyIGgg
PSB7IHNpemVvZihoKSwgLUVOT1NZUywgci5oLnVuaXF1ZSB9OyBpZiAod3JpdGUoZGV2LCAmaCwg
c2l6ZW9mKGgpKSA8IDApIHBlcnJvcigicmVwbHkiKTsgfQoJCX0KCX0KCXJldHVybiB1Owp9CnN0
YXRpYyB2b2lkICpsZWFybih2b2lkICp1KQp7CglzdHJ1Y3Qgc3RhdHggczsKCXN0YXR4KEFUX0ZE
Q1dELCBwYXRoLCBBVF9TVEFUWF9GT1JDRV9TWU5DLCBTVEFUWF9CQVNJQ19TVEFUUywgJnMpOyBy
ZXR1cm4gdTsKfQpzdGF0aWMgdm9pZCBncm93KGludCBuKSB7IG1lbXNldChkYXRhLCAnbicsIG4p
OyBfX3N5bmNfc3luY2hyb25pemUoKTsgc2l6ZSA9IG47IH0Kc3RhdGljIHZvaWQgcmVzZXQodm9p
ZCkgeyBzaXplID0gMTAwMDsgbGVhcm4oTlVMTCk7IH0Kc3RhdGljIGludCB6ZXJvcyhjb25zdCBj
aGFyICpiLCBpbnQgbikgeyByZXR1cm4gbiA+IDAgJiYgbWVtY2hyKGIsIDAsIG4pICE9IE5VTEw7
IH0KLyogbGV0IHRoZSBrZXJuZWwgbGVhcm4gdGhlIHNpemUgaW4gYW5vdGhlciB0aHJlYWQsIGFz
IHRoYXQgbWF5IHdhaXQgZm9yIGEgUkVBRCB1bmRlciB3YXkgKi8Kc3RhdGljIHB0aHJlYWRfdCBz
dGFydF9sZWFybmluZyh2b2lkKQp7CglwdGhyZWFkX3QgdDsgaW50IGcgPSBnZXRhdHRyczsKCXB0
aHJlYWRfY3JlYXRlKCZ0LCBOVUxMLCBsZWFybiwgTlVMTCk7Cgl3aGlsZSAoZ2V0YXR0cnMgPT0g
ZykgdXNsZWVwKDUwKTsKCXVzbGVlcCgxMDAwKTsgcmV0dXJuIHQ7Cn0Kc3RhdGljIHZvaWQgKnJl
YWRfb25jZSh2b2lkICp1KSB7IHN0YXRpYyBjaGFyIGJbNDA5Nl07IHJldHVybiAodm9pZCAqKShs
b25nKXplcm9zKGIsIHByZWFkKGZkLCBiLCBzaXplb2YoYiksIDApKTsgfQpzdGF0aWMgdm9pZCAq
cmVhZF9vbih2b2lkICp1KQp7CgljaGFyIGJbNDA5Nl07IGxvbmcgeiA9IDA7IGludCBuOwoJZG8g
eyBuID0gcHJlYWQoZmQsIGIsIHNpemVvZihiKSwgMCk7IHogfD0gemVyb3MoYiwgbik7IH0gd2hp
bGUgKCh1IHx8IG4gPCAzMDAwKSAmJiAhc3RvcCk7CglyZXR1cm4gKHZvaWQgKil6Owp9CnN0YXRp
YyB2b2lkIHJlbGVhc2Uodm9pZCkgeyBob2xkID0gMDsgaWYgKGxhdGUuaC5sZW4gPT0gc2l6ZW9m
KGxhdGUuaCkgKyBzaXplb2Yoc3RydWN0IGZ1c2Vfd3JpdGVfb3V0KSkgZ3JvdygzMDAwKTsgaWYg
KHdyaXRlKGRldiwgJmxhdGUsIGxhdGUuaC5sZW4pIDwgMCkgcGVycm9yKCJsYXRlIHJlcGx5Iik7
IH0Kc3RhdGljIHZvaWQgKnJlbGVhc2VfbGF0ZXIodm9pZCAqdSkgeyB1c2xlZXAoNTAwMCk7IHJl
bGVhc2UoKTsgcmV0dXJuIHU7IH0Kc3RhdGljIHZvaWQgKmFwcGVuZCh2b2lkICp1KSB7IGNoYXIg
YlsyMDAwXTsgbWVtc2V0KGIsICduJywgc2l6ZW9mKGIpKTsgaWYgKHB3cml0ZShmZCwgYiwgc2l6
ZW9mKGIpLCAxMDAwKSAhPSBzaXplb2YoYikpIHBlcnJvcigicHdyaXRlIik7IHJldHVybiB1OyB9
CgpzdGF0aWMgbG9uZyByb3VuZF9vZihpbnQgYykKewoJcHRocmVhZF90IHIsIGEsIGIsIHJzWzk5
XTsgdm9pZCAqeiA9IE5VTEwsICp6MTsgY2hhciBidWZbNDA5Nl07IGNoYXIgKm07IGludCBmOwoJ
cmVzZXQoKTsgaGVsZCA9IDA7Cglzd2l0Y2ggKGMpIHsKCWNhc2UgMToJLyogYSBSRUFEIGlzIHVu
ZGVyIHdheSwgYW5zd2VyZWQgd2l0aCB0aGUgMTAwMCBieXRlcyBvZiBiZWZvcmUgKi8KCQlob2xk
ID0gMTsgcHRocmVhZF9jcmVhdGUoJnIsIE5VTEwsIHJlYWRfb25jZSwgTlVMTCk7IHdoaWxlICgh
aGVsZCkgdXNsZWVwKDUwKTsKCQlncm93KDMwMDApOyBhID0gc3RhcnRfbGVhcm5pbmcoKTsgcmVs
ZWFzZSgpOyBwdGhyZWFkX2pvaW4ociwgJnopOyBwdGhyZWFkX2pvaW4oYSwgTlVMTCk7IHJldHVy
biAobG9uZyl6OwoJY2FzZSAyOgkvKiB0aGUgcGFnZSBpcyBpbiB0aGUgY2FjaGUgKi8KCQlzdG9w
ID0gMDsgcHJlYWQoZmQsIGJ1ZiwgMSwgMCk7IGZvciAoaW50IGkgPSAwOyBpIDwgcmVhZGVyczsg
aSsrKSBwdGhyZWFkX2NyZWF0ZSgmcnNbaV0sIE5VTEwsIHJlYWRfb24sIE5VTEwpOwoJCXVzbGVl
cCgxMDApOyBncm93KDMwMDApOyBsZWFybihOVUxMKTsgc3RvcCA9IDE7CgkJZm9yIChpbnQgaSA9
IDA7IGkgPCByZWFkZXJzOyBpKyspIHsgcHRocmVhZF9qb2luKHJzW2ldLCAmejEpOyBpZiAoejEp
IHogPSB6MTsgfSByZXR1cm4gKGxvbmcpejsKCWNhc2UgMzoJLyogYSBSRUFEIGlzIHVuZGVyIHdh
eSBhbmQgaXMgYW5zd2VyZWQgd2l0aCBhbGwgMzAwMCBieXRlcywgYnV0IHNvbWVib2R5IGVsc2Ug
bGVhcm5lZCBhIHNpemUgaW4gYmV0d2VlbiAqLwoJCWhvbGQgPSAyOyBzdG9wID0gMDsgcHRocmVh
ZF9jcmVhdGUoJnIsIE5VTEwsIHJlYWRfb24sICh2b2lkICopMSk7IHdoaWxlICghaGVsZCkgdXNs
ZWVwKDUwKTsKCQlncm93KDIwMDApOyBhID0gc3RhcnRfbGVhcm5pbmcoKTsgZ3JvdygzMDAwKTsg
YiA9IHN0YXJ0X2xlYXJuaW5nKCk7IGZpbGxfbGF0ZSgpOyByZWxlYXNlKCk7CgkJcHRocmVhZF9q
b2luKGEsIE5VTEwpOyBwdGhyZWFkX2pvaW4oYiwgTlVMTCk7IHN0b3AgPSAxOyBwdGhyZWFkX2pv
aW4ociwgJnopOyByZXR1cm4gKGxvbmcpejsKCWNhc2UgNDoJLyogYSBwcm9ncmFtIGhhcyB3cml0
dGVuIHRvIHRoZSBmaXJzdCBieXRlIHRocm91Z2ggYSBtYXBwaW5nOiB3aGF0IGlzIG9uIHRoZSBz
ZXJ2ZXIgYWZ0ZXJ3YXJkcz8gKi8KCQltID0gbW1hcChOVUxMLCAxMDAwLCBQUk9UX1JFQUQgfCBQ
Uk9UX1dSSVRFLCBNQVBfU0hBUkVELCBmZCwgMCk7IG1bMF0gPSAnbSc7CgkJZ3JvdygzMDAwKTsg
bGVhcm4oTlVMTCk7IG1zeW5jKG0sIDEwMDAsIE1TX1NZTkMpOyBtdW5tYXAobSwgMTAwMCk7IHJl
dHVybiB6ZXJvcyhkYXRhLCAzMDAwKTsKCWRlZmF1bHQ6IC8qIG5vIGdyb3d0aCBvbiB0aGUgc2Vy
dmVyOiBhIFdSSVRFIGlzIHVuZGVyIHdheSwgYW5vdGhlciBwcm9ncmFtIG9wZW5zIGFuZCByZWFk
cyB0aGUgZmlsZTsgd2hhdCBkb2VzIGEgcmVhZCBnaXZlIGFmdGVyIHdyaXRlKCkgaGFzIHJldHVy
bmVkPyAqLwoJCXByZWFkKGZkLCBidWYsIDEsIDApOyBob2xkID0gMzsgcHRocmVhZF9jcmVhdGUo
JmEsIE5VTEwsIGFwcGVuZCwgTlVMTCk7IHdoaWxlICghaGVsZCkgdXNsZWVwKDUwKTsKCQlob2xk
ID0gMDsgcHRocmVhZF9jcmVhdGUoJmIsIE5VTEwsIHJlbGVhc2VfbGF0ZXIsIE5VTEwpOyBmID0g
b3BlbihwYXRoLCBPX1JET05MWSk7IHByZWFkKGYsIGJ1Ziwgc2l6ZW9mKGJ1ZiksIDApOwoJCXB0
aHJlYWRfam9pbihiLCBOVUxMKTsgcHRocmVhZF9qb2luKGEsIE5VTEwpOyB6ID0gKHZvaWQgKiko
bG9uZyl6ZXJvcyhidWYsIHByZWFkKGZkLCBidWYsIHNpemVvZihidWYpLCAwKSk7IGNsb3NlKGYp
OyByZXR1cm4gKGxvbmcpejsKCX0KfQppbnQgbWFpbihpbnQgYXJnYywgY2hhciAqKmFyZ3YpCnsK
CXN0YXRpYyBjb25zdCBjaGFyICpuYW1lW10gPSB7ICIiLCAiUkVBRCB1bmRlciB3YXksIHNob3J0
IGFuc3dlciIsICJwYWdlIGluIHRoZSBjYWNoZSIsICJSRUFEIHVuZGVyIHdheSwgZnVsbCBhbnN3
ZXIsIHR3byBzaXplcyIsICJtYXBwaW5nLCB6ZXJvcyBvbiB0aGUgc2VydmVyIiwKCQkiV1JJVEUg
dW5kZXIgd2F5LCBvcGVuZWQgYWdhaW4gKG5vIGdyb3d0aCBvbiB0aGUgc2VydmVyKSIgfTsKCWlu
dCBuID0gYXJnYyA+IDEgPyBhdG9pKGFyZ3ZbMV0pIDogMTAwMCwgb25seSA9IGFyZ2MgPiAyID8g
YXRvaShhcmd2WzJdKSA6IDAsIGJhZCA9IDA7CglpZiAoYXJnYyA+IDMpIHJlYWRlcnMgPSBhdG9p
KGFyZ3ZbM10pIDwgOTkgPyBhdG9pKGFyZ3ZbM10pIDogOTk7CgljaGFyIG9bOTldLCBkaXJbXSA9
ICIvdG1wL2dyb3cuWFhYWFhYIjsgcHRocmVhZF90IHQ7CglkZXYgPSBvcGVuKCIvZGV2L2Z1c2Ui
LCBPX1JEV1IpOyBpZiAoZGV2IDwgMCB8fCAhbWtkdGVtcChkaXIpKSB7IHBlcnJvcigiL2Rldi9m
dXNlIik7IHJldHVybiAyOyB9CglzcHJpbnRmKG8sICJmZD0lZCxyb290bW9kZT00MDAwMCx1c2Vy
X2lkPSVkLGdyb3VwX2lkPSVkIiwgZGV2LCBnZXRldWlkKCksIGdldGVnaWQoKSk7CglpZiAobW91
bnQoImdyb3ciLCBkaXIsICJmdXNlIiwgMCwgbykpIHsgcGVycm9yKCJtb3VudCIpOyByZXR1cm4g
MjsgfQoJLyogYSByZXF1ZXN0IHdpdGhvdXQgYW4gYW5zd2VyIGNhbm5vdCBiZSBraWxsZWQ6IHRo
aXMgY2hpbGQgZW5kcyB0aGUgY29ubmVjdGlvbiBhZnRlciA1IG1pbnV0ZXMgKi8KCWludCBkb2cg
PSBmb3JrKCk7IGlmICghZG9nKSB7IGNsb3NlKGRldik7IHNsZWVwKDMwMCk7IHVtb3VudDIoZGly
LCBNTlRfRk9SQ0UpOyBfZXhpdCgwKTsgfQoJcHRocmVhZF9jcmVhdGUoJnQsIE5VTEwsIHNlcnZl
ciwgTlVMTCk7IGdyb3coMTAwMCk7IHNwcmludGYocGF0aCwgIiVzL2YiLCBkaXIpOwoJZmQgPSBv
cGVuKHBhdGgsIE9fUkRXUik7IGlmIChmZCA8IDApIHsgcGVycm9yKHBhdGgpOyByZXR1cm4gMjsg
fQoJZm9yIChpbnQgYyA9IDE7IGMgPD0gNTsgYysrKSBpZiAoIW9ubHkgfHwgYyA9PSBvbmx5KSB7
CgkJbG9uZyB6ID0gMDsgZm9yIChpbnQgaSA9IDA7IGkgPCBuOyBpKyspIHogKz0gcm91bmRfb2Yo
Yyk7CgkJcHJpbnRmKCIlZCAlLTU3cyB6ZXJvcyBpbiAlbGQgb2YgJWRcbiIsIGMsIG5hbWVbY10s
IHosIG4pOyBmZmx1c2goc3Rkb3V0KTsgYmFkIHw9IHogPiAwOwoJfQoJLyogTU5UX0ZPUkNFIGVu
ZHMgdGhlIGNvbm5lY3Rpb246IGVsc2UgZXhpdCgpIHdhaXRzIGZvciBhbiBhbnN3ZXIgdG8gRkxV
U0ggdGhhdCBub2JvZHkgZ2l2ZXMgKi8KCWtpbGwoZG9nLCBTSUdLSUxMKTsgdW1vdW50MihkaXIs
IE1OVF9GT1JDRSk7IHVtb3VudDIoZGlyLCBNTlRfREVUQUNIKTsgcm1kaXIoZGlyKTsgX2V4aXQo
YmFkKTsKfQo=
--00000000000026de1606638d96c3--
