Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586984;
	b=b7kQB+7dIktdERK6H0ZWDyk0eOvQc/KKs/4tOcI26cGtUluCD5NLHFDIJB1qojo2cvqv
	 iQo6OCt4NvU3wFG1kS7VcGCpHaLTPQPaLJU0oAE/mzmpOLFLHEEiIJ4f8qtY7R1XaD/iH
	 UiTgfWF0K2d69LhWsScXakaMFa0qvA+xbOm5mxA5hC/StCpenpXTpMDNQFZvJJ8emteCf
	 7hsl67Jsez6sVM+IgwiWoPa6V4LH3SSZqRpwXMk2XuF/t48rIBhYHTEPIgfGkuHhqfTX4
	 6X12ZGzw+EEJPJqi2oQF/ccq578VKH6jqYXGQWxMFxq69v821j5W/xRoJj2/PvpsqPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586984;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=W39tJvhBCzl1RQcCFewnSP7xC9YxPcVVPK/ftkDdRoQ=;
	b=hFQSjGQFxagfjh4e1uh+tgMQja9Hm4Fv6wRbi/fvLBobUBxxWesoEkDMQKEY9ysCiKta
	 IanVeGjM/3bPc5ihCfSlZygPPsQm1qYDOWuI7YBJinMjhtdk4IrX7FcwykvzunvkGbpN1
	 jCWF3TaSr60Xj4aWnQ4kT2KxZJ9M1KHn6riA2QCl0HPSHjNpX9y1rcXZsrlvt6Kq0/u0I
	 mOowkRNf7wpPwA69eCfnMN+/jFC/NNVeusC7iGPRgOiOJn9NS7MhyvpC+cNavf+rQNr/z
	 st3uQb6rI8rDuxhJHelG6LmkqXXL9CFV0Axmn9mmW52aGPNbgfvDlkYWgAYVWMdkKcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ec1qNYpa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8957F606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 09:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ec1qNYpa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E55A21F000D9;
	Fri, 18 Dec 2026 09:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586984;
	bh=W39tJvhBCzl1RQcCFewnSP7xC9YxPcVVPK/ftkDdRoQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ec1qNYpaHKVblDTMdnxpw9VYAqT+FefiujiEREdAhNk5YJ5iXopvPPk/vPYLsiqjC
	 OD9UDpgVzIK5s5SDGfm6+1T7mO0gFGMEfdIupd3Ea2IprsmkTHDgdpETYun0/8uXk+
	 K2qx5O+9Y2ea1j7FUCZXgtTcI4tsGtbtpqqkDvpxPJ2B3aRORMaFPvXMcgPCXauVQS
	 DTHH5oIvwB+GnWfnT7TQDP+u9cA8DSq1Sq/yTy5XuoMOzbn+KvHMZPQWHy3ZBJ3Uzq
	 gVRJjVq1Gya3zVtftWDJHFRH5lSdqty9sxL5bXoqsjOlleFaIe1pR8UINKZVP74+kk
	 U/uPBsYIFazWA==
Date: Fri, 18 Dec 2026 10:43:00 +0100
From: Christian Brauner <brauner@kernel.org>
To: Erin =?utf-8?Q?Kalouskov=C3=A1?= <erin.kalouskova@nic.cz>
Cc: viro@zeniv.linux.org.uk, jack@suse.cz, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] fs: introduce explicit STATMOUNT_BY_NS_FD flag
Message-ID: <20261218-militant-kaufpreis-eisbein-89f6c45b1251@brauner>
References: <20261210-behandelbar-skifahren-gesegelt-b6f675f6e8c9@brauner>
 <20261211202902.344975-1-erin.kalouskova@nic.cz>
 <20261211202902.344975-2-erin.kalouskova@nic.cz>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211202902.344975-2-erin.kalouskova@nic.cz>

On Fri, Dec 11, 2026 at 09:29:00PM +0100, Erin Kalousková wrote:
> When mnt_ns_fd is set to zero, listmount / statmount treat this as if
> mnt_ns_fd was unsed and proceeded to use current context's mount
> namespace.
> 
> Flag LISTMOUNT_BY_NS_FD introduced in this patch (and
> STATMOUNT_BY_NS_FD, which are the same) explicitly requests use of the
> mnt_ns_fd.
> 
> If this flag is set, mnt_ns_id has to be non-zero.
> 
> This flag is for statmount in conflict with STATMOUNT_BY_FD, as they
> both share the same field.
> 
> Signed-off-by: Erin Kalousková <erin.kalouskova@nic.cz>
> Suggested-by: Christian Brauner <brauner@kernel.org>
> ---

Please split into semantic changes and test changes. Thanks!
