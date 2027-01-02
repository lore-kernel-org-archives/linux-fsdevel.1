Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899540;
	b=RXhyyH28Odjc0n+ux9I2BWhBIRXxkt7OCAtqQIm/3bWB7QlApFdkIWM33jimlSTL2YRN
	 02uG2KAv4ru3y3kmNfGdxYhFLLWhVqZgAZckHNpfInkaEHpgzCiXgs52Gg7rGDFnRxZ8G
	 hUchyAWfXPFG1l8dpAw6cuNuUpM0jSCUQH/eoBMYK5quW+D3N6P/xffwExfyUC7pxSQiV
	 ib1cT9jeZ9UhWbwaD4QSGTVvN+HMEY82WZ7E2MJPrFx5Sp5HOkLkBKbL1mfdBhQlpbIHt
	 nl0NTckcJRE5f0lZC3xgIeNW/mdpQ+vP9McldlMbXos42DY/WrIje53BoMKqJHMrteA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:X-Forwarded-Encrypted:X-Received:
	 MIME-Version:Reply-To:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1gFsNMxledhHUxFg6XeBAKYWinC0PtV6KxTQRo9saRw=;
	b=I5mZ5nYi2377T7pnlbSuZhVnvPJQVJHlzLiB6QAr/7/kBAdwfeawOo9NldI7nCmHNb83
	 Ob3Wwyg6WvG2ebzkRNP/QiYIGsZLKdhBp/06tQD1Gm6oqe+8B4uEnPohYBNSzuDOdjRXv
	 wP3fBoy7UY6tuhn2t5B2qAHu/nZWzCm1y6DHZnGGT3LBfq3pbyRtIcwaz6Sl9C9S9vQ96
	 qbcOAkOVWsX6RP+ZPXft5xedjKRh3pZJbEtwgpmDAViMX4MyYcSfScwNdAXXi//1Zi5DO
	 Mj6xcR9nvQduL0Kk3h/Wb8Nt7c17sVP9FGqr88Ptisj1XKlBeloyNXZy4OUp3BxzhSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=har.mn;
	spf=pass smtp.mailfrom=har.mn;
	dkim=pass header.d=har.mn header.i=@har.mn header.a=rsa-sha256 header.s=google header.b=SS0o8fRv;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E77606A68F
	for <linux-fsdevel@vger.kernel.org>; Sat,  2 Jan 2027 14:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E77606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=har.mn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=har.mn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=har.mn header.i=@har.mn header.a=rsa-sha256 header.s=google header.b=SS0o8fRv
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-868a6e0430aso580085a34.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 02 Jan 2027 06:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=har.mn; s=google; t=1798899539; x=1799504339; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:reply-to:mime-version
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gFsNMxledhHUxFg6XeBAKYWinC0PtV6KxTQRo9saRw=;
        b=SS0o8fRvVF5vnn0UxFqTgpCWoJ64EH6IOvSsXxCAhy4tNHo4JeIqdZEeboeTBQ0Kmo
         wg3uzQCMqVcPoRila385COtTtl5fFX4T4FUCLIgG2jycDH22eU45f8pOj6nBD/7TWGig
         XzPKQv8ghFhW9kBU3L4dm+Vk2gVRgNy8g7VayDSKc8NgFIQ41psR18Eslhd4kWpgvxdv
         /uab1DQNsXili+zayK6vZgSvtTxdyzq1vzgeWDl9LOEik7zPaYkiPEoGyjy/SQIFdQcX
         AIB9SCXEWBrq2MjAgW/DpSdCFcPWs6FYF/E4U6DKH+hoLWP5IgdqRLJCc++lI3W1U9Wg
         wiGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899539; x=1799504339;
        h=content-type:cc:to:subject:message-id:date:reply-to:mime-version
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1gFsNMxledhHUxFg6XeBAKYWinC0PtV6KxTQRo9saRw=;
        b=FTl/vTthbpF8KV4U+nFFUXfT2Jf7LrkjQ6ouBbHC03zfBXqgKbD3lhNmJ1YO46aKv1
         TjO8mY2CQGxqROa52oaErtHNV0VOn5tJLv5+tVOLvVW+Hpb3szvwzHs7UxcSoXxQll3Q
         Zklpp2s4NpF2+G1fhwNhRgGeMe44X1RiGsfZUOpIEgc12+7taf88awbcz6SAarLpFgz1
         yY9cSWxePaLa92AJyQvSH2OGVCr8VEyGkktLYXODG+0MKTPeRGH0sDhm+HuMTR33w2Yn
         ZK4BbFWqHTTtXBIkGuQ2Tf3nTyOJnctYb+xeWvSswJOe69b7oipMpk7SZ1pMTd/u+q/U
         xyBA==
X-Forwarded-Encrypted: i=1; AL+hErHT+OPk3+7z3OKDC3Mv0K8sUXe9nAep5jDpjLPgBEgWaU3AbVHjxsfQLDvykZlN4FT/06AIAlScedzs9ldG@vger.kernel.org
X-Gm-Message-State: AB4q+uFDjivPtsC5Md63G4k8EWRwDAH1X3Yobq3F+6HuFWfbssLnTUBF
	K+qeVOZWt4zgdF0QSSYlqfPmYa35E+SrMC/NK+Z1Iy7GKlkSylxqsIYjxXoO4Nz0EBGGj7y5Y5v
	PD5ayjQ==
X-Gm-Gg: AZFdTZdfWPS3xDS3KoTiGGgI83G+42efNa44NKhMhbsEae9NvLn42aoynuy9j9tvU2E
	e5Og1gRdw+A76FUOhF7YxLoqXHTvgCKUvvelmz79YEQjVAIPsMi5LBctmpesztf2oxXltwR9E0j
	tw32WSGEftvho7prdyinBqk+Eg2/eIJQdd4MewnlDvDjt7NUeAayaj6wbTkuFSXm6MRidvXN7D/
	fp2JzUJzxUCb39Pio3NSeOsvW3nHun1/UQak7F9Yfaf4otXemnhbILUa5GdSNvd0LYR5qv8wXCC
	24XVouOP+Yzbg8Vo7py8Eigh1tFh86LM4h5d7mWO/lVswtrWzMo232iRDq/BDiRDdTs1tursECQ
	06CtT9nm6Gz6UkWd4/+sghAi12dXsaljpLBcwOKaTuciu11FKrpXEG7GTrZRhGGxDxYJRLnrN/1
	1iy5xPX+vfCppLzPrDpNtBx8EHMzCTXBFI4WEFKUFyS8ktiTGkwvu+WxZQVY77FlUeYETPAXGM5
	8AWv+H8VlaPljy+rCV1QFrIo8mW2PitoND9o5N6+4TOYqpDeBGdBDilPvanSZu2Z4swi1KdR9AT
	aybO91ehA+TgYaXvVQFhL5MB4YVnXpbwIjrKdmSZscdXLz2Ldr6qOmZ2sC3QHlJpgih2+yrlyX3
	bXQ==
X-Received: by 2002:a05:6820:2911:b0:709:1cc3:ddee with SMTP id 006d021491bc7-73ac3e115f2mr26114624eaf.30.1798899539143;
        Sat, 02 Jan 2027 06:18:59 -0800 (PST)
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com. [209.85.167.177])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm36149702fac.9.2027.01.02.06.18.58
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 06:18:58 -0800 (PST)
From: Russell Harmon <russ@har.mn>
X-Google-Original-From: Russell Harmon <rus@har.mn>
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-5883d42c34bso5025483b6e.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 02 Jan 2027 06:18:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG/aqt3f4+DE5a92I3r07hUg7+FfC+/9/pgJfsPLOovosQXkobb/fIDF6lzAYdiLNe5a3Vyuh6p4irZryRo@vger.kernel.org
X-Received: by 2002:a05:6808:6ec9:b0:4e5:a74e:d6c0 with SMTP id
 5614622812f47-589a40ad4f1mr32196943b6e.64.1798899538174; Sat, 02 Jan 2027
 06:18:58 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Reply-To: russ@har.mn
Date: Sat, 2 Jan 2027 06:18:32 -0800
X-Gmail-Original-Message-ID: <CA+zrezQM5EKJnGGt_tBV4sD3x6QC0h0q9=nmqxd0Hn6rkyE+_A@mail.gmail.com>
X-Gm-Features: Aa3M54qbItNtgIz-ohb-8SpmEba3f8pmig7tfK4RQ0NSEyFNTmW36zQUyWBh_TI
Message-ID: <CA+zrezQM5EKJnGGt_tBV4sD3x6QC0h0q9=nmqxd0Hn6rkyE+_A@mail.gmail.com>
Subject: [BUG] vfs_getxattr_alloc() slab out-of-bounds read/write when xattr
 grows from 0 bytes (plus SELinux/ksmbd siblings)
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Subject: [PATCH] xattr: do not re-query handler with size 0 in
vfs_getxattr_alloc()

Affected version: verified on mainline commit 21a7f44fd076 (7.4 merge
window) and 6.18; introduced in commit 1601fbad2b14 ("xattr: define
vfs_getxattr_alloc and vfs_xattr_cmp").

Triggering conditions: CONFIG_SECURITY=y with any filesystem whose xattr
handler treats size == 0 as a size query even when value != NULL (such
as FUSE with CONFIG_FUSE_FS=y, including unprivileged FUSE mounts under
CONFIG_USER_NS=y, or concurrent setxattr() on filesystems like btrfs).

Problem description:
vfs_getxattr_alloc() queries an extended attribute's length with
handler->get(..., NULL, 0), allocates error + 1 bytes if needed, and
then calls handler->get(..., value, error).

When the initial size query returns 0, krealloc() allocates a 1-byte
zeroed buffer (or an existing buffer is reused without reallocation),
and the second call invokes handler->get(..., value, 0) with size == 0.
Multiple xattr handlers follow getxattr(2) semantics and treat size == 0
as a size query regardless of whether value is non-NULL, including
fuse_getxattr(), btrfs_getxattr(), ceph, gfs2, hfsplus, ntfs3, afs, and
orangefs (note also xattr_getsecurity()'s own "!value || !size" check).

If the xattr length changes from 0 to N > 0 between the two calls
(deterministically from a FUSE daemon, or via a concurrent setxattr()),
the second handler->get() leaves value untouched and returns N (up to
XATTR_SIZE_MAX = 65536).  vfs_getxattr_alloc() then returns N while
*xattr_value still points to a 1-byte (or undersized) allocation.

Verifiable impact on callers:
- cap_inode_getsecurity() (security/commoncap.c): reads cap->magic_etc
  (4 bytes) out of bounds on the 1-byte buffer.  If N is 20 or 24 and
  the uninitialized/adjacent slab bytes match a v2 or v3 capability
  header (byte 0 is zeroed by memset(value, 0, 1), matching the
  little-endian low byte 0x00 of VFS_CAP_REVISION_2/3), it returns the
  1-byte buffer as a 20- or 24-byte buffer to xattr_getsecurity(), which
  copies 20 or 24 bytes to userspace via getxattr(2); for v3 (24 bytes),
  it also reads nscap->rootid at offset 20 and, when mappedroot is valid
  and non-zero, writes 4 bytes to offset 20 (slab out-of-bounds write).
- evm_calc_hmac_or_hash() (security/integrity/evm/evm_crypto.c): hashes
  up to N bytes out of bounds and sets xattr_size = size, allowing a
  subsequent loop iteration to skip krealloc() and write a later xattr
  past the end of the undersized buffer.
- evm_main.c, ima_appraise.c, ima_main.c, ima_template_lib.c, and
  aa_xattrs_match() (security/apparmor/domain.c): out-of-bounds reads up
  to N bytes (and an out-of-bounds write in ima_main.c when the inflated
  xattr_len is passed to the second ima_read_xattr() call).

Fix:
Skip the second handler->get() call when the initial size query returns
0, and verify that a nonzero fetch does not return more bytes than the
size passed to the handler (returning -EIO if a handler violates that
contract).  Widen size to size_t before adding 1 to avoid signed
overflow.

Reproducer and testing status:
No reproducer has been run yet; this report is based on static source
analysis.  The patch below has been compile-tested (fs/xattr.o builds
without warnings on commit 21a7f44fd076 with KASAN enabled) and checked
with scripts/checkpatch.pl (0 errors, 0 warnings), but has not yet been
runtime-tested.

AI assistance disclosure (per Documentation/process/generated-content.rst):
The issue in vfs_getxattr_alloc() / cap_inode_getsecurity() was
initially noticed during AI-assisted static/formal analysis of LSM hooks
on 6.18 and 7.4 using Anthropic Claude. Google Gemini (Gemini 4 Neon,
via Antigravity / T3 Code) was then used to audit fs/xattr.c and its callers on
mainline commit 21a7f44fd076, draft the fix below, compile-check fs/xattr.o, run
scripts/checkpatch.pl, and draft this message.  I have reviewed the
analysis and patch and take responsibility for the submission.

Fixes: 1601fbad2b14 ("xattr: define vfs_getxattr_alloc and vfs_xattr_cmp")
Signed-off-by: Russell Harmon <russ@har.mn>
---
 fs/xattr.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/xattr.c b/fs/xattr.c
index d9f035610f0b..111111111111 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -402,7 +402,7 @@ vfs_getxattr_alloc(const struct mnt_idmap *idmap,
struct dentry *dentry,
  const struct xattr_handler *handler;
  struct inode *inode = dentry->d_inode;
  char *value = *xattr_value;
- int error;
+ int error, size;

  error = xattr_permission(idmap, inode, name, MAY_READ);
  if (error)
@@ -417,15 +417,21 @@ vfs_getxattr_alloc(const struct mnt_idmap
*idmap, struct dentry *dentry,
  if (error < 0)
  return error;

- if (!value || (error > xattr_size)) {
- value = krealloc(*xattr_value, error + 1, flags);
+ size = error;
+ if (!value || ((size_t)size > xattr_size)) {
+ value = krealloc(*xattr_value, (size_t)size + 1, flags);
  if (!value)
  return -ENOMEM;
- memset(value, 0, error + 1);
+ memset(value, 0, (size_t)size + 1);
  }

- error = handler->get(handler, dentry, inode, name, value, error);
  *xattr_value = value;
+ if (!size)
+ return 0;
+
+ error = handler->get(handler, dentry, inode, name, value, size);
+ if (error > size)
+ return -EIO;
  return error;
 }
