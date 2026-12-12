Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088725;
	b=2EiUkzcEOA1Jw1kq5BxXj9uj29jYjlzFWEvG3cZ6UigN74yxDZgLtqC38QKS3oPaQ3Nf
	 BV2A8NqzRAd/wnLB7K75vONlfVze9XQYJGpllc+aUH8hIzhNCH0tqsiC/CW5NqssyWKZU
	 7Sj+hgkXuka9jP5/7Y1R5U6NpQpI4Ym/CfXvThhaa91vLbUsigJdVWe3sbukMzrHdSz7m
	 k+gjlMO8gi+OActQe5WWclAPWCBRa5hj42RkC1NmCeCXiDBLPxeEtLG42PiDVhcEfuyL6
	 Pf+Vlxy2s7c0I8VMn8103o66k1ZTE/B+2tUki2a51Yi1HCpa43YjkiRHuick0E7TizQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088725;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=muo9Ne43Tg/1JaLk4jCC4zs/nNSlm6Re5sHMRdUeAxk=;
	b=E2+ZWpuerHpNANspAGWTq+fNPO8ZXWMUmBjK8SXL82/cnMWD/MQqMx+2mdF+oBvA/o0m
	 VqNn+k5dtVwX4PIZo5Sau/TIBtPayypn1n9pNKB0D28DVWZZR70RBz0daKmmpUL9INqXT
	 nCSElHKaWinUwaKVa2RMQpHhqQNYPwqnwEqgIQYdt4ecRfuBGNW02zGF3S7svCKMpQCvE
	 Y0b+zbXDJhxBnKd1hly4jgnMuBV8a9OmIV8MS0vbalGZDvX9qmTIVjA2coq6p9zQ+7pHM
	 XBkYQ3qWYjBxKy0H3zHnd20oPHEiADazo369LI57UIJ41TOeK4swuauwsm4LPaz7TAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KU0OJSZC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29D1606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KU0OJSZC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797088723;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=muo9Ne43Tg/1JaLk4jCC4zs/nNSlm6Re5sHMRdUeAxk=;
	b=KU0OJSZCyyEm9PriFe3qHXKawEh7bWHD7A7USO13IToayF2VuFpIaF7Nw6zHL31XyokJQ/
	+/DojejIDU2DBWhFPzyku+ChFzqOLdCoenk2TTgr8VxsxrAWR89ehnu6wbAQA6fyISuXpN
	f6X6Efq1SPEDxHveZs44ePWjvZ9Vhm4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-42-cJbXKkhyNMeYgf1KuEyOSg-1; Sat,
 12 Dec 2026 15:18:36 +0000
X-MC-Unique: cJbXKkhyNMeYgf1KuEyOSg-1
X-Mimecast-MFC-AGG-ID: cJbXKkhyNMeYgf1KuEyOSg_1797088714
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AD61719560A2;
	Sat, 12 Dec 2026 15:18:34 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 948F61956086;
	Sat, 12 Dec 2026 15:18:32 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat, 12 Dec 2026 16:18:34 +0100 (CET)
Date: Sat, 12 Dec 2026 16:18:31 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: David Carlier <devnexen@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] pidfd: add PIDFD_GETFD_NO_SELF to pidfd_getfd()
Message-ID: <ax1lx9ZxCvE1bRCo@redhat.com>
References: <20261129212732.805592-1-devnexen@gmail.com>
 <20261129212732.805592-2-devnexen@gmail.com>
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
In-Reply-To: <20261129212732.805592-2-devnexen@gmail.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 11/29, David Carlier wrote:
>
> +static bool pidfd_shares_files(struct task_struct *task)
> +{
> +	bool same;
> +
> +	task_lock(task);
> +	same = task->files == current->files;
> +	task_unlock(task);
> +	return same;
> +}

Do we really need task_lock() ? I guess

	return data_race(task->files) == current->files;

can work just fine.

Oleg.

