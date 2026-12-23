Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991427;
	b=0EmkklWEl1sUTqTvW2ZFnBRaA539wu7yYcKielb1Hefb78rj5iMJQUUu+Lb2IN9D5uOy
	 Vk2bDOvpg0tkYvDzDDv2SbceNYGdG3Yk178hBTuntx5FbFNrU2sv+qin4w6MtWYGeOGSp
	 xBgXbmaA1HX9h+w3eZut8pchROuVAoHuRkO170dOhJGj4qDOG/FyI5RzIx6UXZBZFFi13
	 09hjWrzG5Y2NiQaAWtBP+kibpw2GUsi3dbpEGLUtD1JJzg50AlNK14zvq/dfdNyrNQOGW
	 lxmYbBxZn1RmXhxit8yXgaytCe5jkm4GVWaOaP4xP3pEPVqztf9Msm9woqZc8TOSAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991427;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Date;
	bh=1N48aqasvoo3qF9Q2oW9ZYjIphiYxvq16MFqyXjUaBg=;
	b=DzjdBz6V4TQiPDEg7gDo1dJMl9qIzA/ttHQYm0nA6Z/4FZUm9wE1q0dEreSqR0v5KxOb
	 ezNWd1wtF2vbKIvX3mkPlIwFwvmq97BEXoUSdLJqE9e0vz4mxlld/zA7YMiobEfwG1RBf
	 lx2vmVDbGTwN/M5wDDJaCPVP3RbGa1S1DBO00POsuNPFv8Pw0l6zh9BJ+UuQMQEOgXTaX
	 /8R/Q3Ex3MDZEaN5W78nRSTHYsCVNbn7Z65cQv8Yl2g/oZUi+zK+f5+7bT5/laer3SzJc
	 esfQuAq0pg8p/qxXSJFeDKvDUy6ktL5DwYkeHk2qJFotCsobwE514Lv15ic8Tp9Mc2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=xGQZxE7O;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 319DA606A334;
	Wed, 23 Dec 2026 02:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319DA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=xGQZxE7O
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 65569C92F3; Wed, 23 Dec 2026 11:03:44 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797991424;
	bh=f3HT6QUs+AaeqFkOTwJnE66Cd4wFzjZ+QuJQEhdVEss=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=xGQZxE7OXR2cEdcLaQLeL8Re/0cXSvC7R4WmTN/PAh0EW6wyez/hPkjBPApeONkJF
	 FjLwoOoLdOK8iVR4aURvmDv2WKVywLfIZ9rh+x4M5VyoJ56ZA3iC8ftI09YVEaBcZy
	 mgAzszuLkGS0VULYlqWxQR1D/t1kXAktu2jBclUpb+RmFKlhtAAkBy6oIYNmuMVofW
	 zuCmfVOVLy7OWqauTlfLFruJoX3Gl6mwT3CuWopB5ed72uh2f6HxIpkdSjmqF1bmU0
	 lkmkw6i40W26xl9Cphzd5TVAX1NzEZW8ObwKUNrM6qHyPyUkDkgZXwRZ1PN+a5EHst
	 VA7keHtl7gcjQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Richard Varone <rich.varone271@gmail.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Message-ID: <20261223-ntfs3-03-re-varone@snowrabbit.org>
In-Reply-To: <20261222233159.761986-1-rich.varone271@gmail.com>
References: <20261125-ntfs3-03-v1@snowrabbit.org> <20261222233159.761986-1-rich.varone271@gmail.com>
Date: Wed, 23 Dec 2026 11:03:44 +0900 (JST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

On Tue, 22 Dec 2026, Richard Varone wrote:
> on Windows 11 (26300.10251) a program that opens such a file hangs
> in the open.

Thank you for testing this so widely.  I did not know about the hang.

> Because of the hang, I think this should have a Cc: stable.

I agree, and I will add it in v2, with a line about the hang and your
Tested-by.  v2 also gets a new first patch, which rejects a run_off
that points inside the attribute header.  The code you tested stays
the same.

> Otherwise ntfs3 does not write the change to disk, which is a
> separate bug.

Thank you for pointing this out too.  Are you planning to send a fix
for it?  If not, I would like to look into it.

Showta
