Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877102;
	b=mAjYF4uQFxRoj5Qs4rOCDW0w/VWJFmUhdnU4X6AgNFOzrygReuSHQUFVnvt1s/MBpd9g
	 2zKjT29InOC0kmTrd5eVKIAFCdCQTeJmzQHsoB3RPB3rdCiTKx1xNhoeqb4Yrgkx4RFmq
	 lrDdUq42iwuoZ0SVS2S2dt/KHoofsJCeEfZ3d3pJhQlZfv3DxjYQkXqRaVlDEvrAxnW+y
	 6WvP+wuo2LlrpIG/fnJmYt8lY7eO59SR5GEFK+cYFnO+e8qgIiDI0QVkC1qwEuKtA5EkS
	 JadZNAZcEj8uqXEyjtqZBslro3thx11LTMAP+LMWVza+kpt/zJStf2swFsJMdSNmcoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
	b=WtBfe26f0x56/lDkYhEIBeTCt6hUEH2WpqqIuo0jZzCkS/OjRCxyxWxoGFccZzA0R8/j
	 3PY49/NvDMXyP1er8r2HSA4m8abhfVLaSGPVbnhK0hyEF0BiWWpSmHGQ3avbm+8tpU7fl
	 805ZxRBupCjs2IPFo5wyOqJ5t0bEAqXd/ib2yhfh8ELD/ODeMwvwyMSxlQMjejZSlQqQ1
	 tfge266wc0APCYwgs65uI5RVFP6fF7lTMNaDDw0HrNc/xdVmxwMxgwkmIvrE7ejQV1eSb
	 3mG2X7IpsTlKsBNH1V9fu46Yb1UVKNtuU5ug/LoaJ3x3FcmSTAYmBObn/FdqfEfNfcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNV5ePEa;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B34606F16F
	for <patches@lists.linux.dev>; Mon, 21 Dec 2026 18:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B34606F16F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNV5ePEa
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab58f2d41so48249eec.0
        for <patches@lists.linux.dev>; Mon, 21 Dec 2026 10:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877101; x=1798481901; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
        b=BNV5ePEacqPqDmRndAQ+1dG5Uwv+Bo6gVjOrwthYJ81QBIzXQ/PThsRJieom2id1lp
         X7K9lot2Qd7l/SR+qgkE2HVlUjBBn+OFCjvoa/zBmztevXK3KCub3SAzp+TI6kXp7OB2
         bptBNyTPOTLirQtL5xVgVaIh1M3QXtll9/4GRfE21SURyPxfIWE/d/r5qunzn5pUFmEV
         153Ib7/OxrHui1UKJMxy6QrnDNxUHG8oJO93qfJKG20mgfCVo9qPclG370AVpiNFJBPk
         jO9YY2lBFlgbVfIpLUHs/tAYrkAvBpGZqfwm7y9o1T3ZbhRzfI3XlPVjXS+UwFHnoRCI
         yCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877101; x=1798481901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
        b=0PoB3mMheqUVIBDMuomVPMMG5oVD5X/iMHfMkwlMSTD/SESdjrJ/0SY6It2XvOn63B
         C5CpO43VXCleLBsw1r+LTCvDIzdfPEnauNiBCgoi756TMyTTa6QEVYwLksuL3PCUxpst
         Vfv7liOPAM7csZgNk9JdRXLUkelraDQURMWxK42jkVD4jHlC8lZipbQkFTxf5NkB+uN1
         t4S3+MBixP0tpjtiAI2fngnTRi3PtIkYnfD5AuNGCp0Dnx2FxVs5/PJMtGnWTRDcx/J2
         lYnClSFcM6Ns1kMx5KtzK/ZSxI35xKSuVlL3mNijTiScy/HQ61Ao4FImUHxfXCCTzkVZ
         UEJA==
X-Gm-Message-State: AB4q+uHVjJphngRdB9j8+EDKGhiiurDvSqNgh8QBZy5pYSKT6kvoXM/j
	qbdGpbcV6k1qZa+v7JminYklbwqi5P4XYqjav0YtjLSp61B75DXfM+mc
X-Gm-Gg: AZFdTZcmMqBa6QjaEt/MJq7QGO20eUgQnGTBoWONFta1sl3l/NftTQfIaDk+zpWugOL
	oEzJytZKhSo3QoYjN8aQBQXG29GJqh4rhwLLfe9otDpDODmWD7p+FGktEn6kLwwd+iOHMG3dJpP
	WzH2BB5yNiEJuQPxYQunN8iCdFS5mayk7cPV137IGRiwDUH8m2BEBsYBBqNet8PO3Anm9oUazFR
	Gf39HPf59rGy8yRmnQk+6zVDw89q0uozOKTU4vbo3FbhYcvxs1vEzmx7wD5WyDzwxVHKwFZWfZo
	yKDik5MCx+ls73wCS6NhcrlHuARVcvZ34slkeUpE2xPSRg7rcozFfkE5n5Eb7A90CXQX1ffxfbl
	EFt5DgKaWjpR5hKsjJF9L+opDrG6qsWjgJz4dESyLk8f67LnS26rNoNcNJeoOR1nhl9SqruUv0b
	WjqSJSZjfS7sCJVDq0WpBU4V/0vSkaD5ObYUW7ukD28f1DQGkplly7gmTn2kyEYx8tAP7/MeKOD
	XF5gv0nSEfDrgm/VOPm/JdS/+JjRNBdsvaRjaTxAJbGTUAUwgv7KdWWHUVIZUYaZknpZf60VZPg
	Wp/7KHS4hfxOwafRscavu5078lpA2o6z7V8Wv+PgF2xVvf0K9zh0MdMeo3JMuduDvB9qfcHkmk8
	KiqNxXMWusu87q9El
X-Received: by 2002:a05:7022:e886:b0:1bb:1c51:64d9 with SMTP id a92af1059eb24-1c1506b6a39mr9523529c88.20.1797877100838;
        Mon, 21 Dec 2026 10:18:20 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm25273426c88.12.2026.12.21.10.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:18:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:18:17 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Jonathan Corbet <corbet@lwn.net>, usbb2k-api-dev@nongnu.org, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] Input: yealink.rst: Fix wording,
 quotation and typo
Message-ID: <aylspqP1QxkJMR3d@google.com>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-359-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221171316.1184659-359-sashal@kernel.org>

On Mon, Dec 21, 2026 at 11:54:34AM -0500, Sasha Levin wrote:
> From: Manuel Ebner <manuelebnerli@mailbox.org>
> 
> [ Upstream commit e0e7f6cc8d81ef39293fbe0d19141680ec414599 ]
> 
> Improve readability.
> 
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
> Tested-by: Randy Dunlap <rdunlap@infradead.org>
> Signed-off-by: Jonathan Corbet <corbet@lwn.net>
> Message-ID: <20260908115551.1345764-2-manuelebnerli@mailbox.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> 
> LLM Generated explanations, may be completely bogus:
> 
> I recommend backporting `e0e7f6cc8d81` to the checked-out **Linux
> v7.3.6** tree.

Yes, that will undoubtedly be the most important stable fix ever.

Sasha, you may pull whatever you want into stable trees you run, but can
I be please left out and not CC-ed on this crap? It is not good for my
blood pressure.

Thanks.

-- 
Dmitry
