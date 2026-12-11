Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001968;
	b=0PyOlQh8dVtUcR4yIsDFZH/X1ByIo/TlY2L0dCE98uLggf7r4SU6QkesWijJKLq/+zt2
	 KQDVZHV8u+h0M0p2OHLaI8BCcvalaIu9vi0pCGt2UKKEgJDFVjFoTJ56jVcI2CpU/iEH3
	 Oon8vNTPKGhsxpOtvNJ6ncr/sO39bvS4P/5IjgPrdgio1pjJ9A1AulQSJEJjFhe7hHei0
	 o2fY6mnRs9mAqWRZM9XzFYEfB6h26wtaW3mcl/Oyrt8z6Ym7PSdAJ8WpZbfChS94apuUR
	 Oy2ki9pUYtJOy4wEYdryGUcU+PY+5edCJskdMhEUOTvWx4cY69sjrmjfK13myqYvCEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001968;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=XPnF3IlbSCBZg15DY9gkVk9uzLkRWmn2B8+36O+a3kw=;
	b=La4D8w7D0cB63L9oAHFeMYKz/G//LelOK2oUPxGSiwOAzQSf5Z5pazZuQRDm6/YYa2Lb
	 lQYaC8ARpCGwAs/WLgtXQsnjsXcah42yQgdJqCH865LSdtc1TfpD2ltW3DYePJhxPRMfI
	 Y4FmTrSM3/ZnlgZTNvgX1GGInZOOgTc8cHFlzfuE56mU4n7RVEUsMwfrHm4T7h1MKA55V
	 1Wi8lJ3MQ/DzWJV9oAIsw9hST/7PMdUC9cpWpXW27oHh+Qyd2X+LxbgfCBSCeoQ4zKRdM
	 7BvJsFVY2rGyZIIVehgR3c3vo/7Qh5gJ2/MAiXh4uqN8/Z9svTdoXyQ4EWpj1YjV8NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=LwH9bJ72;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C71606A31A;
	Fri, 11 Dec 2026 15:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=LwH9bJ72
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797001964; bh=jkcVQ/NEBAc7m2y+KeZDdk/mFuGBnlINCWsPTw+59zo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=LwH9bJ72Cvd3jtC9WYXN1NL+kTPPe5mmHQQZeU5xJb0d06WofggE1VLckjXTe7IW9
	 9GfmPDaMgSel8BgaihCiE6b3zFIXiRw7X8H11ZFk4TxsUHeSl9ZDU2jXGWwCqPD3ny
	 okRANfxB09bd1KAvqxOrdQ7UlpapwTyBcWCh4d+H9FBz7ChUVfjRrm8sanZ5nSGxMj
	 G3HY3b/x/quX5AOOKnk6yoE3x2iFdYX1TzlDzJ4xqcaEDADYWIH6mDJLTcXyOVn+K6
	 54TcTuXWUkDirb6DWnpzdRZEldT2Dpa3dworuR7va5fBIZW7x/CbsdvqK0sgiau4HC
	 Obx55KuLJhBAQ==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id A8E311177; Fri, 11 Dec 2026 09:12:44 -0600 (CST)
Date: Fri, 11 Dec 2026 09:12:44 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Mikhalitsyn <alex@amutable.com>, josef@toxicpanda.com,
	stgraber@stgraber.org, linux-fsdevel@vger.kernel.org,
	Seth Forshee <sforshee@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>, Shuah Khan <shuah@kernel.org>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Natasha Klaus <natalie.klaus@runtimeverification.com>,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/3] A few user namespace/idmapping fixes
Message-ID: <axwS7OPpClBx8yA4@hallyn.com>
References: <20261209145227.114323-1-alex@amutable.com>
 <20261211-exzess-trauben-kritik-10249fb2913e@brauner>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-exzess-trauben-kritik-10249fb2913e@brauner>

On Fri, Dec 11, 2026 at 04:07:40PM +0100, Christian Brauner wrote:
> On Wed, 09 Dec 2026 15:52:00 +0100, Alexander Mikhalitsyn wrote:
> > In this small patchset I suggest 2 sanity fixes to make sure that we
> > prevent objects belonging to the user namespace from being owned by
> > foreign IDs (i.e UID/GID which are not mapped to the user namespace).
> > 
> > Examples of this principle include:
> > - user namespaces themselves (when user namespace is created we do
> >                               k{u,g}id_has_mapping() against ns->parent),
> > - all filesystems (in generic VFS code we have sanity checks failing
> > 		   with EOVERFLOW if uid/gid is not representable in
> > 		   sb->s_user_ns).
> > 
> > [...]
> 
> Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
> Patches in the vfs-7.5.misc branch should appear in linux-next soon.
> 
> Please report any outstanding bugs that were missed during review in a
> new review to the original patch series allowing us to drop it.
> 
> It's encouraged to provide Acked-bys and Reviewed-bys even though the
> patch has now been applied. If possible patch trailers will be updated.

Thanks, yeah, I meant to reply yesterday.  I think it's all good, and

Acked-by: Serge Hallyn <serge@hallyn.com>

though I could imagine there being a user out there who's creating
ipc entries as overflowuid and happy with it, and now may have to
work around this failure.  But it's probably for the best.
