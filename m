Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724492;
	b=J4NwNiFdU/CtI8ylgIVkzvhUHcjarqUmmX9Pa+OtEgkdQUAOLO0QnUCb8O4nvr+9h3uh
	 ieWQ2P/BsnvS2Zw/y82uD7AhY1y+SQ+eMtmMMPzNXq7Of1dlcH+rKTQSOILb3KY513ioX
	 seGytmT1Yq3sHhUvUKidFVcNe2fCHwF9gvXVq+Cq5QKwaPKuHKBM28BoBxsoW0TUXEMne
	 Wm24/yzWjcB+KPApxLgUYvyGQeyiEjyvn9NfnYuUhIzUo1gNG05/4lM3tPXcBqCH4MzD5
	 OkdgkMcSRtIF50dlgW8lUQs+QW6y1Dz/9fqRyPfk4L4w5kT9fJLIIGOkj6TK+hF2L3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ox+JepPyqJSxKP4edFiCEuAGXM7zyGJ8uC719m0Zs9M=;
	b=Mvuod9ssZQhIi3aCiesAJLsKVCbi4u2J00wp9thBuhaqSLwwZMD644uqORvD+rT10IT9
	 TUEUltR79VlelKxC3hw86HFV5JknlVloOYQ3XY0vWO6d/u4KHy/x2XFGrgPsT16um2yU1
	 8VhBYif8c8GXPrFf8M4ggEMKJ4v9lGYNfILeJlmO1bSg+aNh35EVzhFBovpqlIWz3GHTf
	 681nls+i1WOgZWGdAZcwvBg1SHJ+J71owlCv+N+L2tLZGBK7qG3jFtMxVSlAPGSVBcWtN
	 49zXhgNiO07vVKZRm1/F23RsyvE9ObjnQ9saLs3IydNti3tfVWI8EifSXTEBazMCikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxTkIbqA;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB33F606A32D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 10:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB33F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxTkIbqA
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so432305f8f.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 02:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724490; x=1797329290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ox+JepPyqJSxKP4edFiCEuAGXM7zyGJ8uC719m0Zs9M=;
        b=wxTkIbqAob3Zb+H8I8BgzL/pfz4AL/wOXLbE9hvZ2HrrCd6vaJ1d2Gfu2VVlrNRinQ
         AHUf5UHpQPL4H88onoMolwdz5dGHsgb5Cqs/qozHfhpZQTUtrD8Z+AjxDHvikpcLPzZ1
         dxEdljVoAKwGyQBi6nfQWITClrfZGpWS1wGRIpFra4xAgEjsj7H/DZQYmwATS78DuPcv
         6Ow0TrXDbt5bk9/C++ucKtCEXvGHKJFtHATBdOe+NPeoMviCxHPAdelkAj8IpHWEqrIC
         WzoOklLRUZBZmNF5isy1fejI2HsMTMrOjEvAlkn5sayvrNE16XdxJARfWE43qasmKCbo
         IKpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724490; x=1797329290;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ox+JepPyqJSxKP4edFiCEuAGXM7zyGJ8uC719m0Zs9M=;
        b=mGBlEO4OFF/l2EseI5qsN8XLfL3nx+kIw3SGem2zBIyawnrhTATUniogq/3hdMWCb9
         kFmq14kIervSLh+VxzCE223+eKvz/9XS7cPq+V/0+aRmx65KciWXwb9aoZURh/GxhY3m
         Lxk9UjH2SAJ/mLpZc73PB4xikswWonnaJKdcAweQLVN1H6jfPTthjxzDbtTRf53z0eC/
         gkeN0r4DANxkESffsZHVdbHsyGo8jKoweplZ9rr8qMIgMcRSa1SqTfhohUVbMEdUmJv2
         RLaeXClM/j1s+W4X1Db7/WITs4B1sLMAq4um//DgqHquwfsuzncnGRs2wggjBKWxBVGD
         fVhw==
X-Forwarded-Encrypted: i=1; AL+hErEk5OyScomaLtlCDyqomem6JSXzDEkZtVVSNBDXinfYsmONi9uFruWqHrs+Lf4upvZqZsTWvcNQc0SpeVO4@vger.kernel.org
X-Gm-Message-State: AB4q+uGIYWHzbP4zUygWaMojNv5jTqVNuYh3eglQBfXGa63vFvKYSsMo
	TWlCR8WhpQovVxiw7eZULsSxRu/2apBGLCnpspa8nZ0zkBzFn9LVNRMp
X-Gm-Gg: AZFdTZdDVNdFrgIN9KKfkXvGpgvooSx8dXnyAO5Link/1ann7jhGjypvbc83fHeRW6I
	nx5G5vDBuAyhnvN1DQ877rAydiJKuBK4md5cqSHKxox0gwoDkG9tf9tJJVT2KXE2PM8BzJzlRw7
	3zeKX+lecaSFlQGSMmkpZ0FK0TMw+UUjCBLtHBOr9GEgIF/PtuMkjfOCGanuViNpaJPv0ZlWm8e
	He2Eceyhw7WQRfpAb3UHOITi9r7MlvGP3h8Wk0tBplBMaG82Smo0q9xyGV/OHB3s50UVqFhbMrd
	+aEaR6aB5usVOjbolkV5J0DJCvnd8dWyrwsNoTpYIK7HnRFe1Vq/1wDdvuOxlPMQa28FmSgOZg1
	VG2P7z1U+yO+BZvSx47RoLz/kpdEf7WTar0JbWq9tbh8gi1uW5DuWAW3IH3o1s+TK53E5DOsNp2
	dZZwQws2ky6U3qPJQnGhSF/3zqVflQ9ipv3ew+2y0DeoNnoN0mDMZZ0Ok+/dfathWC3+iyDmMbk
	jaxj5kw84g6lkR8ZYf/4+6/4Ha1E+Du+oVgkSDOURC04h7l+b1Jm7jSbrmHqzS/i9ax6Mp4oVZw
	rYy7mwII1WnPW6qQQqFc8PcP6RxLL3QPeuyN93nxJ3Gu4hJInPrEsaOXCVKk9Cc3RE79lRkNNFa
	sgrWqnkyWkKc=
X-Received: by 2002:a05:6000:4310:b0:4a9:6c58:178a with SMTP id ffacd0b85a97d-4dd81a59c7amr4538574f8f.12.1796724489829;
        Tue, 08 Dec 2026 02:08:09 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm30986017f8f.3.2026.12.08.02.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:08:09 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 0/2] ovl: fix lower idmaps check regression
Date: Tue,  8 Dec 2026 11:08:05 +0100
Message-ID: <20261208100808.1221072-1-amir73il@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Christian,

The check for same idmap of all layers is already in 6.18.67 and it breaks
podman --userns=auto [1].  Podman idmaps each lower layer with separate
mount_setattr() call and same userns, but we compare the idmap objects.

I was worried about exactly this when I applied v3 [2]:
lower layers with the same userns idmap, but not the same idmap objects.
That is why we only fail the mount when index or nfs_export are requested,
and suggest mounting with index=off,nfs_export=off in the error message.
But some distros enable index by default, so the users don't ask for it.

Patch 1 adds mnt_idmap_equal() and uses it in overlayfs.
Patch 2 adds a selftest, which fails without patch 1.

The helper is in mnt_idmapping.c, so please take it through your tree.
Patch 1 has to go to stable.

Thanks,
Amir.

[1] https://github.com/podman-container-tools/podman/issues/30442
[2] https://lore.kernel.org/all/CAOQ4uxgZag+6MrkJsCXucUBWDaKWptkoZOStZ6Ns4+17Lw+=hQ@mail.gmail.com/

Amir Goldstein (2):
  ovl: compare lower idmaps by their mappings
  selftests: overlayfs: accept equal lower idmaps on same fs

 fs/mnt_idmapping.c                            | 37 ++++++++++++++
 fs/overlayfs/super.c                          |  2 +-
 include/linux/mnt_idmapping.h                 |  1 +
 .../filesystems/overlayfs/idmapped_mounts.c   | 48 +++++++++++++++++++
 4 files changed, 87 insertions(+), 1 deletion(-)

-- 
2.56.1

