Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153304;
	b=jSFwUX00UHYIBzWQLeOrwQFiYP2WtF9K4BPkpJpcMDYHdJ8/bXD3pODasaWehIZhzxoi
	 Z0UGrOCZDHgag6P8aHQf8MTOIhHZpc6G6P0203HQdSAM6EEueJLJ/hI1OcsmUCoP6aBSX
	 EkJMPYjtZDoS361v3Iwwv2e/EwqMSrGmQFUe5JRXGbC0gXqCQatKzVMg2qtmZQ83PPtP1
	 0iAgdRfwukoCtn2gH6TleQI69nV/sbozYsO2X7PconkEMqZBF/kxpvWrwEuioNaNTij/h
	 E1/ryeM2rPFY6mCcZU+ugqmbhfSAzncYQgTCZEK/SXMQ3C7bOUXbGmlvBdZ1YqcMY8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153304;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Reply-To:From:To:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=qmVgAxqmk2pcyu25u61GY19O+rLSgtVrYAimsM2yX+cJ/wLyZWLGfpZB4Z+SQme34jCw
	 ga95Ab5VsRsZTIdlvnVy4ZyJlUv1yoGeeYC0kIGAZyHyIFZQ/6aMsuePIHqwP5jloPagg
	 ezHk+9HezBfkUf7WfP7o0zOavFeFifiL++EppMtV49nB3TSy1Jzu96yN+50+fYmeUqhgJ
	 PawdWmhiUlXfpxIgCaV4M8kySEa9wsguIL+HTqOEF5BAhxfpfqEcR01MfS2CfB+sK0pd3
	 /lPocWAEsAigTUvsF1X2CfBN1gDgqFBKSRpZJpKAlQLiKOnyC6sMgYJkJW8KMVt37NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ellebelle.com.au;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=ellebelle.com.au header.i=@ellebelle.com.au header.a=rsa-sha256 header.s=kt3co6kucy4gs3ltu5eavzfgscaknibp header.b=jvnsI9fq;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=C74dvTZG;
	arc=none smtp.remote-ip=54.240.8.97
Received: from a8-97.smtp-out.amazonses.com (a8-97.smtp-out.amazonses.com [54.240.8.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50DB606A31A
	for <patches@lists.linux.dev>; Tue,  1 Dec 2026 19:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ellebelle.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ellebelle.com.au header.i=@ellebelle.com.au header.a=rsa-sha256 header.s=kt3co6kucy4gs3ltu5eavzfgscaknibp header.b=jvnsI9fq;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=C74dvTZG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=kt3co6kucy4gs3ltu5eavzfgscaknibp; d=ellebelle.com.au;
	t=1796153302;
	h=Reply-To:From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=jvnsI9fqUFZ9PK4D3MEK8IVqhGNgLUvDX9lr3GAepS+LTltyzkNeIBRaXAWgu7fY
	2UlqcjlP106lkIO13WWPXyJf+1jaXEdYva3Z3QwuPRDDd8BznyhjcAYvb1r74jKW2wz
	w6hoqYDzn1ZK3Ae5HDGy+OMjiuraSu5+O5ruW7cPeC6t9lzRVG82Ki3/fHfcGwzDkoX
	QUj7zmi+MV6RrG8+cnPvyNyaZ74K8t+cOJxp8hZtuCmAp+dXx8s5GKH/wO7XuOuk3L0
	tfu0YYd1TZOZE8xI8RQ+1kxEzF4CDmnhw8N/N+S64p3vp6ZTZ1leLwCwAdYcr7JPDxg
	7rdN08gVFA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796153302;
	h=Reply-To:From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=C74dvTZGM/0wTCF+ub8+iD77UTyBPMroBCB8uZyxiYbGT1+sSTPmhR6XU3CdVTlo
	HHzeLIV4uYvH5CWmMn7kweudsJUkb33Z1VKebV1YFSeNCXtS4nL3oIrUySiB6Lrs9Wo
	mbvz8BGJaOz9jQDOgGehFcrYIMBBL93aKWZqYAek=
Reply-To: account@financelimited.co.uk
From: TW - Finance <linda@ellebelle.com.au>
To: patches@lists.linux.dev
Subject: Refund Update...
Date: Tue, 1 Dec 2026 19:28:22 +0000
Message-ID: <010001a233145ec5-50d2e712-5851-4959-9065-d70c9c06d9af-000000@email.amazonses.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Feedback-ID: ::1.us-east-1.irwIOCDiAcdB/X3yFhqxUMr+pKAOBuT5ojFT/KRr2Rk=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.8.97

You are qualified for a refund of accumulated Trust Wallet gas fees. Contac=
t us for claims process. No claim or processing fees are required.
