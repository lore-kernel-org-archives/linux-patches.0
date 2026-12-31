Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798727332;
	b=DuOX+u2bipkg9+5FcvN2EcmdUyV7BQewuDh3XECRuGD5tJq80rtcbK8JUu2rV+2gqm4v
	 RRx8/ptGELkQFu25/F84550k+LhEWYdPCGf0kBDGZpcr5lcyew3RVLmSbawwxJf8s7/e8
	 Z3pVkOZrip2CxtAoMkRD9XNEVX8J+enmR6octsCGQdEo3W8+Fk1OTXtamnYieox0yFu39
	 IKWFVk80hr+Ml315gnEn9NSMAPESn0Pblgu31kI2NTnMqniP+qmpqTXZ5TvrXAnXkM0rQ
	 ms8aGyTJjEHvesXVXGKKTazzuL/tC+HIjzbeTiUlcpIK/ffdTL9S1iuyzEuEbUoctLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727332;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ooWkvg/kCGvom25G3aC+5jvKNo0ePDqAvp8xTgDmOpQ=;
	b=i0PCubR+Mh3PrAsMcZsMPFRyDzXb4mgUGxTb0qWV0c5fImKMo0xKh5292s0XAGAL/Z3G
	 JJ7l3gojiBG1nYMqrbzi9XgXjDYkMqTvlQw74q0ItOrJTjsjfphGkZNy0ZbZqM2kl7ESA
	 Nv1m4QEvg+/pjRF/mOk/btQQu2C7dY2R3osz+cjsPZQLkS7hTNP4ia2BuEFxM5dzW9c9I
	 aqWRNrQXjlGxhzX+0iZmzdoTyLMWhB9vAodk29wMdONaUbKUyHbTqN/Ga3mZTUdDftjdF
	 AWwmThQI68IXAoWMJaUGG6CqXCQcCNOROqg4gE9w1CGek5+kHIC70/7f51l59fVatew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=mYJXxYL1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.91
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021091.outbound.protection.outlook.com [52.101.95.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4369606A683
	for <patches@lists.linux.dev>; Thu, 31 Dec 2026 14:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4369606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=mYJXxYL1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MasvDOaSaDLDV86I50IGOqD3G11uzVb128r8qhZIDSewNGREnIIziMD0UhMzHKfXb3T0tbK1StIaTXirCeFwkLLyros/gWnlt04xLS0ctEjuUSiRfopBSCfWi3J9ShhOr4cS6Np8TGTkTANq7yv0OK1Hq+LjyAHSDU6435zdf3PVR+W2cYbRlRtWaA84aJc6Kwe5JaZYF3WKbvchcXHMEZSo1hMCNbwUKi2OBPCewR2g9bdGt+ybvVICN0NZEXdBYTs5GA2WutPz24Nk9JLIVHZaidWMFZX8xM7dpnZmnwMtwGVfQXY4JBbaHAqqqLC1oFWl6oQBjuzWFG74SF/EgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ooWkvg/kCGvom25G3aC+5jvKNo0ePDqAvp8xTgDmOpQ=;
 b=LbrGrtBV1xYg22ouT3wf7Oz0/jSE9Sl4bfkCCAzZLTdxtyLjv0kDYf7io8NIKDzl+gLbIBlgxyqFXOHGwKCt8hgyKcZXWfzSDF7KMcgnvhOA6cQ9v9hnpD86+0LbXzr/Xb+jpYxEqLCuThiG9oUQ+xUmfmMIbVP6CczUlQO1XF9fJsgz9/HMeBXoQiYgMK69RPlCroJXw2Cjn2785gU0O/8yZNlbJ+Xynm9Xge1Npi6uyPFzUhdpoYxvICGnOuAy8h58c2+1v8wasKpGXHoyOJlMDKBNhw45Z8MB3MFAoDbKvadVJo/GVdnSNuOPlyoTzg50UiBa9w5whSYBErA3oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ooWkvg/kCGvom25G3aC+5jvKNo0ePDqAvp8xTgDmOpQ=;
 b=mYJXxYL1GCxYhIccMuMSonLqE+Wea9OTm3++7TPMvxkiISnkua6rOdtWv4gATM/0i72PSL2y+igoW6K9F25RZ/O6ymLOPtCFB52XEqUQuNy1v0iTsWKmhhzNIb/qd5vNuW80rz22txS3DqyWEHfd7UDCgYWElnlLVf2jEaJnSBo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:1dd::12)
 by CW1P265MB7882.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:210::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 14:28:48 +0000
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa]) by LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 14:28:47 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 14:28:47 +0000
Message-Id: <DNYZMEK9VAO0.2ZTMOSSY3L5KW@garyguo.net>
Cc: "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <patches@lists.linux.dev>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH] objtool/rust: match the generic `unwrap_failed` of Rust
 1.101.0
From: "Gary Guo" <gary@garyguo.net>
To: "Miguel Ojeda" <ojeda@kernel.org>, "Josh Poimboeuf"
 <jpoimboe@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
X-Mailer: aerc 0.22.0
References: <20261231045949.48552-1-ojeda@kernel.org>
In-Reply-To: <20261231045949.48552-1-ojeda@kernel.org>
X-ClientProxiedBy: LO4P123CA0309.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:197::8) To LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:1dd::12)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LO0P265MB4041:EE_|CW1P265MB7882:EE_
X-MS-Office365-Filtering-Correlation-Id: 91aea024-dbef-4490-837d-08df674a61d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|1800799024|376014|10070799003|7416014|56012099006|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261022105027099003|261009223027099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TnnpBC9XWmUkhwJSecZ3C6r5pRvkiTdkkOaKJ4TuOBioRirCZIaY6V0U6BykIeuzx3M9aLD5DyUxPU/arEPGe8DKitWt9SIQkpW7ZyKmitj4QqK7gQ8Ty1RQQoepxGui+yzZDsTtBUUXkBxYPrO3ALChfSy3tMaf0JPBEGTwhjdnSxOye5Caeq0zZS3dSOkFGdfC19BWrkSQGzOzHJobRn9n/HJ5MZQX1ZeNXEsc+BmuFrWgWqsW2OXqKZogSScrGXud43WXkUZa7xOGW6XHn78sDkjRGo4mu1aSooLwCIDQhOOc1EshcT2rHmWalVONWlri4TomqqERFDaX+D1jkxrFfW6Ulx6LU/E0gPHNmT0rcn0m6VbKQZmIMNSUhPD8fmXUFowU/ZgNMxhED3Syki2S75RmK6XavTazd8gjj31ex3sU3RY25D5LXiH+K6HwB/6xPGCByewd7UjuXhAGhMY3ZhF3cCWFRY6hOtyKgexOnykM1J38sYuJBDfw1kyKz7mEeh18qBxqThYDvx+4KF0NyipIFcnXJv1TmLxvm0bVPSDxObxszBukJKiKrxqwt08B7l3zWMyBJMgGrGkExUOgYmYFXndy+FuB6ZK39YE0iVdx4BUV3tFX8sv/eALNOBmiRzXG21uJTPugo7H4C6A5g3cPuwxc1nfa1JVNZ/Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(376014)(10070799003)(7416014)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eGlvQjJaeTFTeFJ4M0xTTnVPRHdKRXo2eS9vRHV5cWpySWJzSDl4U3E3UmI2?=
 =?utf-8?B?ZHF6RG41T2htMlVmeGtqU3VoSWNsd2hqaW5nMDdUMUJJQ2oxbDFuMTVjTmlJ?=
 =?utf-8?B?MldQemhsMWQ5b0tCMEk3MDBnQUpocVZVOGtUZHJtdldiRUFmZkFxaFh6NGtK?=
 =?utf-8?B?bHhEMXFQL2J4eExwc3RwTkdCYkQrbm5peElaOGlPMDN3c2ZaSjJ6STE3MDJW?=
 =?utf-8?B?WjFFVk5DZml2RGhTQ3psSk94T09BN0VFWUxVRTgrcGJML3M0RWZBL0pCRXd4?=
 =?utf-8?B?dlpybTIxWUwyWUVDUlRsUEd5U1ZSeUFtL2M1Qkd1YXEvS0dDL3gwY001K1ov?=
 =?utf-8?B?dGR2RW9GNndsVzZGM0w5Q214a3VWUGtDWmtYQ2U1cDhyeVFRUExrS1BEcjBs?=
 =?utf-8?B?YWdGNjJyZ1BtOVZnbm03QkdzaCtmY2VQbU1kOVFvL0x4eXBacG1kQzFsemZh?=
 =?utf-8?B?NXpNSDJzWVRrSWQya0t6NnJKM2ZUbndDMnQrOUJyOFZtQURIaG9VWmFZOE5z?=
 =?utf-8?B?TzYrQ2tiNml5R25za25Pc1pvN0Z3c25nYzUrYTlPb1V4Sjh1Rjdaek1OcDdY?=
 =?utf-8?B?OC9RTTV3Wkp4TUt1Kyt6Vk5yQVhwMTV5VkFqTzYyQndHT1Z2dW1MaGtibzA4?=
 =?utf-8?B?cFlzY05UbVJsYkJrYTRMSW5jeGtzM2dVSDdhTmpRdWxpTUc4MnR2cjVqNjVE?=
 =?utf-8?B?UUhENmhNVTBDMC84bFpwaWtNK2kwZk1tYlVYd3U0KzF2MGgrci95NjUyWHZ3?=
 =?utf-8?B?Q0dNRWQvbTFiZTlTRjRZYzcwazRpSXY5OXQ3K2VxUS9kMmNJS3loUVhDaFV6?=
 =?utf-8?B?aHJ3bnVMcjJuWDY0WHJFelkvTFhvdzF1ZENiV1ZTbTNFTWJYLy8yV3FkeWE1?=
 =?utf-8?B?TzV4WU90d3NIRnBpaGRJM0N4NDV0VkFIRmErQ1FvN3pPaS9nZmlMUHluMnZZ?=
 =?utf-8?B?S0RxdmhVK3VRbUZwdUtXZEJ2d01GVkJ6eGxvUzU0cnIrYVA5dnhwYmRGaVlq?=
 =?utf-8?B?Q21VQWNGUVA3WklHU243RTlmcklkTEZYNWoyNTViNlBDWXA1azZLN0VtMmtO?=
 =?utf-8?B?QVZybU9Xc0ZDTC83cVlXVjRTdmk4dERPS2Zkc05UT3dyN0l4a1dsQkxtWWV0?=
 =?utf-8?B?eGxKWDJkWkhzSG9Dcjc0ZWxaSEtjZEoySTJ5QzNtNVN1QXFSOVdiUnFFckln?=
 =?utf-8?B?dU5XUDhQbjY2ZDhEODhQbzZxVjczRk5kSE5OdURCYWVEWllJWnhieVN5MzNY?=
 =?utf-8?B?dlZoQk02cGNCRGdteC90YjIwb1BCWFJZOHNCQkcyejl4NXZhbHA2KzR0YVRF?=
 =?utf-8?B?OG9LYkJkVzdFM0tEUjRpQ1Q4Wm5OZk9weXdOM3FxWkdyUUN6QUY1UGtqd21p?=
 =?utf-8?B?OTVZSVBwZEwrdldxeHVnYm1tUkE4ZVoreU1zdSs2dnkxWnNrZGUvb3phUWJH?=
 =?utf-8?B?Z2syZVZwSlB2dWdwTWpOZmlmZEFDamdPL3M0T1NEdEtXOVZ5VHpMUXZ1Rktp?=
 =?utf-8?B?b2xOWW9rYmc5S3VROTludGZVRFhxWnpTdGFwVFhiRHIxNWxLMnlzbEVGTTVW?=
 =?utf-8?B?ZTdoNkxBRlpuQW5KeUliMmQ2RXYxU20zUGw0S0p0K1lCL0MyNnNxK05UVUZq?=
 =?utf-8?B?Z2kvZFd3ZW9KZVAzSlIxZW5vMWUyTEszZkZHeFd4OTJ5em0xdEdGb2ZhL3Js?=
 =?utf-8?B?OHh1NWw2TVFxeUI4bXp1RnhzaHBIQkZ6SzB2RUhqd2NhWDhVVnp1UjJ5L3Bs?=
 =?utf-8?B?b015VjhJYUZCVlovcG9Zd1h5M0VtdGdTVjB1SmF4dWVleHIrb1RxUlByekph?=
 =?utf-8?B?MGVLdTNsWUxhMzdJZnB2cElSUDl2bUNpVVdvbmdVSVBrV2wxb3dXZ2cvcldp?=
 =?utf-8?B?UHV0VHBiM0RxMVhnbUtyNGNIUjNHWGVzbjROVndaQ0FwS0N5bStrNTFzSkY1?=
 =?utf-8?B?NnBCMlhWc01UMVhCSE8zdUVaOU5hejBON0pNTk4zUmlzTTh6ZXVWNCtGTlZU?=
 =?utf-8?B?YUNmdkR3QlprVnZiT3Y5M2haNWkwZjlQdlR0TDhiZ0Jvc1ZMM2p5N0JJUVZM?=
 =?utf-8?B?dUlwUnZOSkFZaVhkOGFZQkxtVXJSbnpwVzR4c0xJUXhLWWdvNmt0bGRVVUNq?=
 =?utf-8?B?UWh4c1JxNnVTYjhJWG4wR3R1RWVBWE5PT1MwSC9SMTYwNUZrNkNJQXlDdXBn?=
 =?utf-8?B?eEM1Tk5FcFdDcDUrV3NHKzdKQjFRY1JKUDJvQTBHRmRadTdCa1dKMnhqNHNn?=
 =?utf-8?B?MnNxZllmSFIxaTdEeVdiTExyN3lzSUViOVBMSnZoOE1OK1ZQcGxZY2Z4MEh4?=
 =?utf-8?B?MTBjWm5rRnRYTmE3Z2JqSmgwTnZsaXU3Yi9HTlhldytBZWJlRlZrQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 91aea024-dbef-4490-837d-08df674a61d9
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 14:28:47.8339
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 20JXhgyomvqOx8D7HfCWaYM5u3X1VWKOg+ZKCxwxflh5ObqAdGke4j6kzOX891kyyBY9sNMJH5hqvr1U05zmBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB7882

On Thu Dec 31, 2026 at 4:59 AM GMT, Miguel Ojeda wrote:
> Starting with Rust 1.101.0 (released 2026-12-24), under
> `CONFIG_CC_OPTIMIZE_FOR_SIZE=3Dy`, `objtool` may report:
>=20
>     lib/find_bit_benchmark_rust.o: warning: objtool: _R..._6kernel6module=
6Module4init()
>     falls through to next function _R..._13InPlaceModule4initBy_()
>=20
> due to calls to the `noreturn` symbol:
>=20
>     core::result::unwrap_failed::<kernel::alloc::AllocError>
>=20
> because Rust made `unwrap_failed` generic [1]. It doesn't fail when
> optimizing for performance because each crate gets its own copy of
> the function.
>=20
> Thus look for the name anywhere in the symbol instead, like we already
> do for `assert_failed`, which is generic too.
>=20
> This covers `unwrap_failed_inner` as well, so remove its entry.
>=20
> See commit 56d680dd23c3 ("objtool/rust: list `noreturn` Rust functions")
> for more details.
>=20
> Cc: Josh Poimboeuf <jpoimboe@kernel.org>
> Cc: Peter Zijlstra <peterz@infradead.org>
> Cc: stable@vger.kernel.org # 6.12.x (Rust is pinned in older LTSs)
> Link: https://github.com/rust-lang/rust/pull/164059 [1]
> Signed-off-by: Miguel Ojeda <ojeda@kernel.org>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  tools/objtool/check.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)

