Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893159;
	b=bQROZtyizQJKuyRxuLlLjTXyblbiba9NJi6d5DpV3ymToUn4+Hos/9ZdN7XS7ypq+KKK
	 XNdc8vntcnvcu+h2T0pFVFkFMLonssAuok0smaDH/ELuSZbdi6Xpo6iPH3FlsnM374qB/
	 s2ItqYQdxotzgB9wjC/VtA5WVrQ9Pyv6UH9v34muatX/3fS16OQMoQLdLca5RtD2gVmhS
	 7Dro4B97Rih00qenY2kmbY1zIsyq3VCHgfSg1rOpDuzgu7pTjgND0gqqNVUeL3DzvsQzD
	 SgF81zFoMOoMaipDI3CUp4VHKt8fOBVReJONDR0NoC1IrJfBKdpSMyEzOi2a6TeBHnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893159;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=ATq2m1q7GiX6T3ZzZmgOQwQvbKmUFULY9qnMAouY/Ee8punDxQFXJ0JdAjWKebuEy6D0
	 +UIbKtcw4VtZYGUtpz+QpUy8wniSYQmkAO6Q+toGJNJI1xH/dS51QobvvcN3n34T7dENq
	 W6tJ4XNdLK5XY4i1OcHRm7KAaNvL3F395Xh763KI9t821fXhWU+tmBdT+XaEIGrOf4H6+
	 WbF77F+lWl/CqqerrNmzk7JxqSJCRdSkeckHxZmzKsreJleaoPSMZZeV3URgs3KVjdSkS
	 QgXYBbC54ljfsGArNFyk/WbteBUTBL5w+hw3WPS4gZ/wDuWEl5D3TEzs8JkV6T5i32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=iTjAYXgF;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=o5Shxvv7;
	arc=none smtp.remote-ip=23.251.234.3
Received: from e234-3.smtp-out.ap-northeast-1.amazonses.com (e234-3.smtp-out.ap-northeast-1.amazonses.com [23.251.234.3])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADBE606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 08:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=iTjAYXgF;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=o5Shxvv7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893157;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=iTjAYXgFFjBMyfIHdmL8QMiX480tduljDsw2h0t7dyXxIo+qnFwUx2wKLH+/M5Xk
	xuUGb8qywwdudy/vwnT02F1ppFefelv5HnUD6XX+RzVvKbtqbQZa2Flqe6nEuFA/q0/
	m19cJ5mcezlZr1Oq5D6nikxMTMDju4LW9bzdaWC3+X5rSllURD4RpRgMusgxklTO/3w
	ns4GkL4oqfWdWYk2CgzSq1ezcmc6/kBxgftj274U1rX1uRM9nQbe7jbeMqGNULQuLRj
	THp6FeGdHOhGmvoO5UAyh2NEdjAG/yY+h+FBH498EhWb9+8wnSWTVPl3jBmYA+bYiZC
	A6S71ohwxA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893157;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=o5Shxvv72+/Y8LKk/1dKRNNiTkvWKfugermH7HHKEr6rxIGUZsfUMwT1bxPJ38uX
	V1sM3tZHci6eYt6EK84C3FRIyff40uTxWpI4Y3U6f92BYEpoLRKUaznmmhkME7Hm2Av
	MJDj+cfRp8CbdUdKOSlwU1nAJ6idG/P010yosUaM=
From: Customer Care <care@chinamailservice.com>
To: linux-fsdevel@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8C?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f2da9de-88050226-e893-4f74-a217-c446793dba0d-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:59:17 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.3

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8D
