Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891769;
	b=VHCij6dsrcZReknSpmzdaXG1LlcHp3RMfceTujgi1BdyYLgxXzKgNbYLwfzBnWsI0rWs
	 YLkb0sKr65bYIkDAevgyf2GPTjC3itNfb/TckimtE4RkEQr8INCqBBth+ZohIj5L0MoSF
	 /zo6JJtlFRIA6G+QLG2joyl+Z5JhrzSxz4LTtBpj1SD8mhqCGAwO9y6vokckCmGx2uFX/
	 lys9EhlhsPyEE4Bk0n8B1tMaYlxPtNnMtDOIXvYKpilLXMrD0D0bKv8WNlJDJ/95EKh1K
	 dWlpQEgMXjkCk46BGXB4I5Hju3+/rJGJ6m6SMG1mn6mZPGtdNlY31s4W7cTctla0qAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891769;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=w6PN6DDb3OVC2Jrp80464YuWGzz9N2sTAPpN4r7Ndigt/SdQatG2/LSVim8/6+HkaFhU
	 E++9vA80Ve/vc00pEI3KJWweP6qwZNuzOjJLyWrAHByk5Qn0GQ57hMLtPMKerh5fJn+qA
	 gGUlTeXJSrPceNjRcWqAYscpXuAEGHyXu5uo+9sX8t8mqsJoWjQILCdkx74/q1jrFPWpa
	 obtY3Ey/k7jTXBr8wh/QMwDzPaMC+BpG7oc3Wq3ZHtwqO+6/s0Gynbz8oChjDNDApJakZ
	 bE5iyG6bSfxgKpu8RIMqCHtCsnTG/FvD7Co3twvZpIfR0gXi6a2Vuan8w4f/10Xmjtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b="PaIjpJQ/";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=HNsKJmLX;
	arc=none smtp.remote-ip=23.251.234.100
Received: from e234-100.smtp-out.ap-northeast-1.amazonses.com (e234-100.smtp-out.ap-northeast-1.amazonses.com [23.251.234.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB26606A68B
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 08:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB26606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=PaIjpJQ/;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=HNsKJmLX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796891768;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=PaIjpJQ/DcCZzWs2VAich4NfQCXowc5DfXwpzvbwtS6PVU60R33P5pgYfhL88Iv8
	Vp3+tWdt3SGFTH5M5eiOLuYOJxR9V0C++ArgokUevy5dwiKMbYAyT8m+XiUsRu3U73b
	80X3n6BfKhkEaaxmM5wCv22vwxkYcvOpxKMm+MHEorRGmtVshqBMSjy2itMYy5ABIRw
	hfbTgI7e8uz6AmRPqDKo0et9byuae9BpnKMHXTkHg5YdoPKRNrdfOMKJoGg2J6pbzKn
	74GDx87ZtveEG3QSpi8rYCD+8CdM8btCQg1LQEz0RR4fQSLMcMgpnx9RoZUQt8+Gvke
	q21q+VTHYg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796891768;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=HNsKJmLXNp43Ru159gKwXURwNfKeY0uDtgxmduzJd+MvZhOtaawljKkW9Icb4/a3
	hd6+9U353uC/r1ndDmih925geu+9FwPC6/vN38tVg7LxqKjEfWHS/o5moFKhB1SqwmZ
	ILujJBQLT3b4J+5FroYt4357yyGy+gtet3sp7ZJ4=
From: Customer Care <care@chinamailservice.com>
To: patches@lists.linux.dev
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8B?=
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f187462-509dd6f1-66f0-41a6-9521-7925abc49f80-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:36:07 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.100

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8B
