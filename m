Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733135;
	b=vovPwrkqfTPwpVnjNdo/5GyCaU/r7sq+Lq0VYYClgQ82A/MEHbCVwc/6vxQmKFBRvtie
	 W4CbO3MzqFEx2JhnA90qQCfGzwiCUrABEcJWJ9PbnFqZLOStOrWYq7gcpXx2KRynB856k
	 696r6f+oM8uMshG8Qp+FfPrEAUhpCGvNREgfTr3L90jfBba6W56lA6F0asifNLWCX77lc
	 Yhec/S2VXl+jp59PZIFQUG7e0+BcTAHbtBk4anP7e2GPMZfM1lCuS60HFNKcSCabB/AIJ
	 0EtBLxejpJ+c/dW6tJ3O8G12KUVt3L1yYKxpFKlJHwFCSYtA7DCEYPw8l+SYSgIu+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qAGpR6O+Eo/fGukYEmqvu6VLaVANC6tWXGAx7KbXs2o=;
	b=sFrEpCoE7KwkjpfGNTeTISo4bpYe5JGosRMQSuJwZrPE8FRkJV2aSC0wYyud1C8qOZe1
	 iPjx5N/WWSAvKGSWy5F0Z3Nxt5J+tpb5AGi28MvEflzroBy5bjA6dUkw72JrOetpyUqUr
	 0ckRHg4BkOCeUH+Kw+yyPg+RZspfKGEAT1eZWXf/cXhWHzHChrqvGyxM0KPCoQI0iza5Q
	 59pxbh6qPRZHX+r6FzylmX8mtfWR+Jfx29czmo9Lqrvad0kp8dlnhOoG2SLs51XXwsLHX
	 XMa8Iwuu60ByvgxcByD8+O785u8UBKUFUx/eQaaajD3ygOAuQ05n5GNE3bjT52nfA/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLHpOssB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C04F606A32F;
	Sun, 20 Dec 2026 02:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLHpOssB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 575DC1F000DA;
	Sun, 20 Dec 2026 02:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733135;
	bh=qAGpR6O+Eo/fGukYEmqvu6VLaVANC6tWXGAx7KbXs2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OLHpOssBCfxJJaQT9H0tzaTgd57IP/JSjAQzSmiMoBwjPTS9y9dFAU4XTER42cC5o
	 0YWjjlw0TES1Wsq3f9iSuoY3xe/Tw0fKlD98eca2iqlQBEDsN6DmbjXlF+tJTzn7hT
	 KQjm2Y4RXX4164HYCQYIqofWmTF0xM+dte8rrxjYGjFHmiozJ9N9AWw9cSgrVt8aoV
	 3l6iJZ8+P+2iK0L2aDCoK1ifixN1bZ8dJ091S1kwaiqbZ6AnaFWGhNQAra7cWg7qM4
	 mSEywyCRcKmeG7I1pLLAj7upfM8A/4IUrYGA0GQ0Qefy6cLFPbpSqQ/K9p910mh9zY
	 UDJPzSb2hWQNQ==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	syzbot+5897b3c764f5989ea942@syzkaller.appspotmail.com,
	Jeremy Dean Clifton <deaner92@yahoo.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 289/747] Bluetooth: hci_sync: Disable connection works before draining
Date: Sat, 19 Dec 2026 21:18:21 -0500
Message-ID: <2026-12-19-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <9c7d6f65-d7e2-4a89-8c43-c02af23d1115@oracle.com>
References: <9c7d6f65-d7e2-4a89-8c43-c02af23d1115@oracle.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/17/26 19:36, Harshit Mogalapalli wrote:
> Upstream's preceding 56abe5c17b4d ("Bluetooth: hci_conn: Refuse new
> connections once HCI_UP is cleared") supplies the missing guard;
>
> Nothing to drop, maybe we should apply this commit ?

Queued for 7.3, 6.18 and 6.12, thanks.

-- 
Thanks,
Sasha
