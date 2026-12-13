Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.108.82.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165346;
	b=iIFN64QtiHdOH6GCqTcDe8d/KeUYYOHZdu+NTYs4ARTk3oEEKjCbx9Z+ajxJ+pp/iKQb
	 /cT/uRBK3fBVYmILG3Q3/yjWIC6ZDnN5/3ECwT9Ec4rm1o5nfRIkvkrvLWtgAOr75+JVp
	 CbaZ2+BWZz114LDPL5CmEJ9Gd+AjtXQzp/rwUdv7sjIuqYuvd2I5xbD5U/cjI+2BTAnA6
	 FZ4iSZNbF92IoKEJAGG2pQv6nR8ohnVmkOUVVmVA2c5rgOFzVre7U56v54gZkRiKUkTE1
	 CrnklK4vWVZbP5A1Lg4gQtZ4DHJ9A7GckYdFBMQrt/OvgaXaYGtL/ivnLknHQIPGRYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165346;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID;
	bh=U3k1yxlbA6h9azfNbcYz1NI/IhkWds5ktTB/CYPBtk4=;
	b=yxoex2gajK9zqmkFGDAd3BytTztwuiJTYHYD8VJZVYNyCK6CwHFfK0/5M6QnUUVhHq/V
	 ka+oqvOhf0KLnvuccbE4ZYk6zL94K4k5pzOMKUD4OM9gT+UGjU2RaAXtZ4HQyPhDt8cMI
	 eSt1qJPBB3b9xeIpUrXkXyKUihhQ9u334G1nEt8jaoMYjZskMmKh5Z3m0pbv6HOwzz5SV
	 d4GBdqmz3pXBZ0y1SheLE6rxK737QgJTFKRHYN5PCZrw39qsGu1QwSLqsNG3DoKI6/Ekx
	 WijAjVErVa0niKgsmC3DdERSw0D5NlpOD7ZWxfvhRn7UAj4i1OGZ8jFM5sR44Sa9snQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=massivetech.ru;
	spf=pass smtp.mailfrom=massivetech.ru;
	dkim=pass header.d=massivetech.ru header.i=@massivetech.ru header.a=rsa-sha256 header.s=dkim header.b=ZfV2E4J5;
	arc=none smtp.remote-ip=89.108.82.222
Received: from mail.shopvds.ru (mail.shopvds.ru [89.108.82.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF4F606A31D;
	Sun, 13 Dec 2026 12:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=massivetech.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=massivetech.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=massivetech.ru header.i=@massivetech.ru header.a=rsa-sha256 header.s=dkim header.b=ZfV2E4J5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=massivetech.ru; s=dkim; h=Message-ID:Date:References:In-Reply-To:Subject:Cc
	:To:From:Sender:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=U3k1yxlbA6h9azfNbcYz1NI/IhkWds5ktTB/CYPBtk4=; b=ZfV2E4J5ZhyI2MjBQjCzIzOjp1
	mArsEo5SX9R7KikY7Y3LOm7Wp77/LX0i+f5D/ZKmCSuB72U78rTbxjh47ZCrb9/HbS5LKGtUZhkTw
	HFg8JNgDykwXkPLXhMeCK8t4rsLfLa7RXMZ1sYBSW3yLRwuYZaCH3jApfSzPj07Pv/bWZzRVX1EBf
	//GPHfuLvI2PLUkOGROiBQRPP1NYr+MJuQjCpYHp3kAzGIvJmNI99yovBSocPQk5FRU2FxpQvny3H
	FQQrKoKZpglkPluiHP23idqgqEPApaMxeqa7tBaRjQ2bWvnjMEl4ft+W3K0hzip2iRK6vpqsHYseQ
	kzpvYR7Q==;
Received: from root by panel.shopvds.ru with local (Exim 4.97)
	(envelope-from <info@massivetech.ru>)
	id 1xcinc-00000003SiW-0tcR;
	Sun, 13 Dec 2026 15:35:32 +0300
From: Konstantin Adzer <info@massivetech.ru>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
 Viacheslav Dubeyko <slava@dubeyko.com>, Miklos Szeredi <miklos@szeredi.hu>,
 linux-fsdevel@vger.kernel.org, fuse-devel@lists.linux.dev
Subject: Re: [PATCH 3/3] fs: return ERR_PTR() from iget_locked() and friends
In-Reply-To: <20261210-kehrt-robust-unsummen-cc9d9d47c3b2@brauner>
References: <cover.1796132090.git.info@massivetech.ru>
 <367d7105e3efbc364ff4feb2facd723ad5ab0cc3.1796132090.git.info@massivetech.ru>
 <lsd3en6lubxzyaflppzwrtbvauggsvtt4735hxkqle6dfvu23v@inmq34ff5a73>
 <20261210-kehrt-robust-unsummen-cc9d9d47c3b2@brauner>
Date: Sun, 13 Dec 2026 15:35:32 +0300
Message-ID: <179716533220.825374.11582933258246136728@massivetech.ru>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

On Thu, Dec 10, 2026 at 09:52:27AM +0100, Christian Brauner wrote:
> On Wed, Dec 02, 2026 at 12:29:04PM +0100, Jan Kara wrote:
> > Thanks for the patch! How did you generate it?

With Claude Code, the cover letter says a bit more about that.

> That is an insane Cc/To list...

Sorry about that. v2 will only go to fsdevel, fuse-devel and the people
in this thread.

> Let's just convert everyone in one go. We don't get many new iget users.
> A new caller that still checks for NULL is easy enough to catch in -next.

OK, I'll post v2 on top of 7.5-rc1 and look for new callers again right
before that.

hfs_iget() is already converted in the hfs tree (e124d2564bdb), so patch 2
goes away. The crash syzbot reported comes from f40abd54ccdf in the fuse
tree, which adds a NULL check after fuse_iget() in fuse_get_root_inode().
v2 converts that one too.

Konstantin
